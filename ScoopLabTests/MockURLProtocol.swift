import Foundation

final class MockURLProtocol: URLProtocol {
    enum Stub {
        case response(status: Int, body: Data)
        case failure(URLError.Code)
    }

    // URLProtocol is instantiated by URLSession, so the stub has to be static.
    // Suites using it are `.serialized`, which makes the unchecked access safe.
    nonisolated(unsafe) static var stub: Stub = .response(status: 200, body: Data())
    nonisolated(unsafe) static var lastRequest: URLRequest?

    static func session(stub: Stub) -> URLSession {
        self.stub = stub
        lastRequest = nil
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [MockURLProtocol.self]
        return URLSession(configuration: configuration)
    }

    override class func canInit(with _: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }

    override func startLoading() {
        Self.lastRequest = request
        switch Self.stub {
        case let .failure(code):
            client?.urlProtocol(self, didFailWithError: URLError(code))
        case let .response(status, body):
            let response = HTTPURLResponse(
                url: request.url!, statusCode: status, httpVersion: nil, headerFields: nil
            )!
            client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
            client?.urlProtocol(self, didLoad: body)
            client?.urlProtocolDidFinishLoading(self)
        }
    }

    override func stopLoading() {}
}
