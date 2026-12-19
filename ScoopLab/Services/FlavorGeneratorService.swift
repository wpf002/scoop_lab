import Foundation

struct FlavorGeneratorService: Sendable {
    enum GeneratorError: LocalizedError, Equatable {
        case missingAPIKey
        case invalidAPIKey
        case timedOut
        case network(URLError.Code)
        case http(status: Int)
        case decoding(String)
        case modelRefusal
        case rateLimited

        var errorDescription: String? {
            switch self {
            case .missingAPIKey:
                "Add an Anthropic API key in Settings to generate new flavors."
            case .invalidAPIKey:
                "Anthropic rejected the API key. Check it in Settings."
            case .timedOut:
                "The AI Lab took too long to answer. Try again."
            case .network:
                "Can't reach the AI Lab. Check your connection and try again."
            case .rateLimited:
                "The AI Lab is rate-limited right now. Try again in a minute."
            case let .http(status):
                "The AI Lab returned an error (HTTP \(status)). Try again."
            case .decoding:
                "The AI Lab sent back a flavor we couldn't read. Try again."
            case .modelRefusal:
                "The AI Lab declined that direction. Try a different one."
            }
        }
    }

    static let model = "claude-opus-5-5"
    static let endpoint = URL(string: "https://api.anthropic.com/v1/messages")!
    static let apiVersion = "2023-06-01"
    static let requestTimeout: TimeInterval = 30
    static let maxTokens = 1024

    private let session: URLSession
    private let apiKeyProvider: @Sendable () -> String?

    init(
        session: URLSession = .shared,
        apiKeyProvider: @escaping @Sendable () -> String? = { KeychainService.read() }
    ) {
        self.session = session
        self.apiKeyProvider = apiKeyProvider
    }

    func generate(seed: String?) async throws -> Flavor {
        guard let apiKey = apiKeyProvider(), !apiKey.isEmpty else {
            throw GeneratorError.missingAPIKey
        }
        let request = try makeRequest(apiKey: apiKey, seed: seed)

        let (data, response): (Data, URLResponse)
        do {
            (data, response) = try await session.data(for: request)
        } catch let urlError as URLError {
            throw urlError.code == .timedOut
                ? GeneratorError.timedOut
                : GeneratorError.network(urlError.code)
        }

        guard let http = response as? HTTPURLResponse else {
            throw GeneratorError.decoding("Non-HTTP response")
        }
        switch http.statusCode {
        case 200 ..< 300: return try Self.parseFlavor(from: data)
        case 401, 403: throw GeneratorError.invalidAPIKey
        case 429: throw GeneratorError.rateLimited
        default: throw GeneratorError.http(status: http.statusCode)
        }
    }

    private func makeRequest(apiKey: String, seed: String?) throws -> URLRequest {
        let body = MessagesRequest(
            model: Self.model,
            maxTokens: Self.maxTokens,
            messages: [.init(role: "user", content: Self.buildPrompt(seed: seed))]
        )
        var request = URLRequest(url: Self.endpoint, timeoutInterval: Self.requestTimeout)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        request.setValue(Self.apiVersion, forHTTPHeaderField: "anthropic-version")
        request.httpBody = try JSONEncoder().encode(body)
        return request
    }

    static func buildPrompt(seed: String?) -> String {
        let direction = seed?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let seedLine = direction.isEmpty ? "" : "User direction: \(direction)\n\n"
        return """
        You are a flavor designer for an experimental ice cream studio. Invent \
        ONE new flavor. Be inventive and unexpected: no chocolate, vanilla, or \
        strawberry. Pull from global pantries, fermentation, smoke, herbs, \
        vegetables, savory crossover, surprising acid pairings.

        \(seedLine)Respond with ONLY a JSON object, no prose, no markdown fences:

        {
          "name": "2-5 evocative words",
          "tags": ["3 short tags"],
          "base": "1-line dairy/non-dairy base",
          "primary": "1-line dominant flavor",
          "disruptor": "contrast element (acid/heat/salt/umami/bitter)",
          "texture": "inclusion or texture component",
          "aroma": "aromatic top note",
          "why": "2-3 sentences of flavor science",
          "palette": {
            "s1": ["#hex_light", "#hex_dark"],
            "s2": ["#hex_light", "#hex_dark"],
            "s3": ["#hex_light", "#hex_dark"],
            "drip": "#hex"
          }
        }

        Palette colors should evoke the actual ingredients.
        """
    }

    private struct MessagesRequest: Encodable {
        struct Message: Encodable {
            let role: String
            let content: String
        }

        let model: String
        let maxTokens: Int
        let messages: [Message]

        enum CodingKeys: String, CodingKey {
            case model, messages
            case maxTokens = "max_tokens"
        }
    }

    private struct MessagesResponse: Decodable {
        struct ContentBlock: Decodable {
            let type: String
            let text: String?
        }

        let content: [ContentBlock]
        let stopReason: String?

        enum CodingKeys: String, CodingKey {
            case content
            case stopReason = "stop_reason"
        }
    }

    private struct GeneratedFlavor: Decodable {
        struct Palette: Decodable {
            let s1: [String]
            let s2: [String]
            let s3: [String]
            let drip: String
        }

        let name: String
        let tags: [String]
        let base: String
        let primary: String
        let disruptor: String
        let texture: String
        let aroma: String
        let why: String
        let palette: Palette
    }

    static func parseFlavor(from data: Data) throws -> Flavor {
        let decoded: MessagesResponse
        do {
            decoded = try JSONDecoder().decode(MessagesResponse.self, from: data)
        } catch {
            throw GeneratorError.decoding(error.localizedDescription)
        }
        if decoded.stopReason == "refusal" { throw GeneratorError.modelRefusal }

        let text = decoded.content.compactMap { $0.type == "text" ? $0.text : nil }.joined()
        guard let jsonRange = extractJSONObject(from: text) else {
            throw GeneratorError.modelRefusal
        }
        let generated: GeneratedFlavor
        do {
            generated = try JSONDecoder().decode(
                GeneratedFlavor.self,
                from: Data(text[jsonRange].utf8)
            )
        } catch {
            throw GeneratorError.decoding(error.localizedDescription)
        }
        return try makeFlavor(from: generated)
    }

    private static func makeFlavor(from generated: GeneratedFlavor) throws -> Flavor {
        let palette = generated.palette
        guard let bottom = colorPair(palette.s1),
              let middle = colorPair(palette.s2),
              let top = colorPair(palette.s3)
        else {
            throw GeneratorError.decoding("Palette arrays must each contain 2 hex strings.")
        }
        return Flavor(
            name: generated.name,
            tags: generated.tags,
            base: generated.base,
            primary: generated.primary,
            disruptor: generated.disruptor,
            texture: generated.texture,
            aroma: generated.aroma,
            why: generated.why,
            palette: FlavorPalette(
                scoopBottom: bottom,
                scoopMiddle: middle,
                scoopTop: top,
                drip: palette.drip
            ),
            origin: .generated
        )
    }

    private static func colorPair(_ hexes: [String]) -> ColorPair? {
        guard hexes.count == 2 else { return nil }
        return ColorPair(light: hexes[0], dark: hexes[1])
    }

    /// Range of the first balanced `{...}` block, so stray prose around the
    /// model's JSON doesn't break parsing.
    static func extractJSONObject(from text: String) -> Range<String.Index>? {
        guard let start = text.firstIndex(of: "{") else { return nil }
        var depth = 0
        var index = start
        while index < text.endIndex {
            switch text[index] {
            case "{": depth += 1
            case "}":
                depth -= 1
                if depth == 0 { return start ..< text.index(after: index) }
            default: break
            }
            index = text.index(after: index)
        }
        return nil
    }
}
