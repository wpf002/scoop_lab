import Foundation
import Testing
@testable import ScoopLab

@Suite(.serialized)
struct FlavorGeneratorServiceTests {
    private static let validFlavorJSON = """
    {"name":"Smoked Pear Koji","tags":["Smoke","Fermented","Fruit"],\
    "base":"Koji cream","primary":"Roasted pear","disruptor":"Lapsang tea salt",\
    "texture":"Buckwheat crumble","aroma":"Cedar","why":"Smoke and koji share savory notes.",\
    "palette":{"s1":["#e8d5a8","#a8894a"],"s2":["#d9c08a","#8a6a2e"],\
    "s3":["#f0e4c4","#b89a5c"],"drip":"#7a5a2a"}}
    """

    private static func messagesBody(text: String, stopReason: String = "end_turn") -> Data {
        let payload: [String: Any] = [
            "content": [["type": "text", "text": text]],
            "stop_reason": stopReason
        ]
        return try! JSONSerialization.data(withJSONObject: payload)
    }

    private func service(stub: MockURLProtocol.Stub, apiKey: String? = "test-key")
        -> FlavorGeneratorService
    {
        FlavorGeneratorService(
            session: MockURLProtocol.session(stub: stub),
            apiKeyProvider: { apiKey }
        )
    }

    private func expectError(
        _ expected: FlavorGeneratorService.GeneratorError,
        from service: FlavorGeneratorService
    ) async {
        await #expect(throws: expected) {
            _ = try await service.generate(seed: nil)
        }
    }

    @Test("HTTP 429 maps to rateLimited")
    func rateLimited() async {
        await expectError(.rateLimited, from: service(stub: .response(status: 429, body: Data())))
    }

    @Test("HTTP 401 maps to invalidAPIKey")
    func unauthorized() async {
        await expectError(.invalidAPIKey, from: service(stub: .response(status: 401, body: Data())))
    }

    @Test("HTTP 500 maps to http(status:)")
    func serverError() async {
        await expectError(
            .http(status: 500),
            from: service(stub: .response(status: 500, body: Data()))
        )
    }

    @Test("A stalled request surfaces as timedOut")
    func timedOut() async {
        await expectError(.timedOut, from: service(stub: .failure(.timedOut)))
    }

    @Test("Offline surfaces as a network error")
    func offline() async {
        await expectError(
            .network(.notConnectedToInternet),
            from: service(stub: .failure(.notConnectedToInternet))
        )
    }

    @Test("Missing key fails before any request is sent")
    func missingKey() async {
        let service = service(stub: .response(status: 200, body: Data()), apiKey: nil)
        await expectError(.missingAPIKey, from: service)
        #expect(MockURLProtocol.lastRequest == nil)
    }

    @Test("Successful response decodes into a generated flavor")
    func success() async throws {
        let body = Self.messagesBody(text: "Here you go:\n\(Self.validFlavorJSON)\nEnjoy.")
        let flavor = try await service(stub: .response(status: 200, body: body))
            .generate(seed: "smoky autumn")

        #expect(flavor.name == "Smoked Pear Koji")
        #expect(flavor.tags == ["Smoke", "Fermented", "Fruit"])
        #expect(flavor.origin == .generated)
        #expect(flavor.palette.scoopTop == ColorPair(light: "#f0e4c4", dark: "#b89a5c"))
        #expect(flavor.palette.drip == "#7a5a2a")
    }

    @Test("Request carries key, version, model, timeout and seed")
    func requestShape() async throws {
        let body = Self.messagesBody(text: Self.validFlavorJSON)
        _ = try await service(stub: .response(status: 200, body: body))
            .generate(seed: "  summer porch  ")
        let request = try #require(MockURLProtocol.lastRequest)

        #expect(request.value(forHTTPHeaderField: "x-api-key") == "test-key")
        #expect(request.value(forHTTPHeaderField: "anthropic-version") == "2023-06-01")
        #expect(request.timeoutInterval == FlavorGeneratorService.requestTimeout)
        #expect(request.httpMethod == "POST")
    }

    @Test("Prompt includes trimmed seed and omits blank seeds")
    func promptSeed() {
        #expect(FlavorGeneratorService.buildPrompt(seed: "  summer porch ")
            .contains("User direction: summer porch\n"))
        #expect(!FlavorGeneratorService.buildPrompt(seed: "   ").contains("User direction"))
        #expect(!FlavorGeneratorService.buildPrompt(seed: nil).contains("User direction"))
    }

    @Test("Prose with no JSON is treated as a refusal")
    func proseOnly() {
        let body = Self.messagesBody(text: "I'd rather not invent that one.")
        #expect(throws: FlavorGeneratorService.GeneratorError.modelRefusal) {
            try FlavorGeneratorService.parseFlavor(from: body)
        }
    }

    @Test("stop_reason refusal is treated as a refusal")
    func stopReasonRefusal() {
        let body = Self.messagesBody(text: Self.validFlavorJSON, stopReason: "refusal")
        #expect(throws: FlavorGeneratorService.GeneratorError.modelRefusal) {
            try FlavorGeneratorService.parseFlavor(from: body)
        }
    }

    @Test("Palette with the wrong shape is a decoding error")
    func badPalette() {
        let broken = Self.validFlavorJSON.replacingOccurrences(
            of: "\"s1\":[\"#e8d5a8\",\"#a8894a\"]",
            with: "\"s1\":[\"#e8d5a8\"]"
        )
        let body = Self.messagesBody(text: broken)
        #expect {
            try FlavorGeneratorService.parseFlavor(from: body)
        } throws: { error in
            guard case .decoding = error as? FlavorGeneratorService.GeneratorError else {
                return false
            }
            return true
        }
    }

    @Test("JSON extraction finds the first balanced object")
    func extractJSON() throws {
        let text = "intro {\"a\":{\"b\":1}} trailing {\"c\":2}"
        let range = try #require(FlavorGeneratorService.extractJSONObject(from: text))
        #expect(text[range] == "{\"a\":{\"b\":1}}")
        #expect(FlavorGeneratorService.extractJSONObject(from: "{ unclosed") == nil)
    }
}
