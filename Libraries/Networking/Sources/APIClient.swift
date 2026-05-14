import Foundation

/// A minimal networking layer that demonstrates a static library target
public struct APIClient {
    public let baseURL: URL

    public init(baseURL: URL) {
        self.baseURL = baseURL
    }

    public func buildRequest(path: String) -> URLRequest {
        let url = baseURL.appendingPathComponent(path)
        return URLRequest(url: url)
    }
}

/// A simple response model for demonstration
public struct APIResponse {
    public let statusCode: Int
    public let data: Data?

    public init(statusCode: Int, data: Data?) {
        self.statusCode = statusCode
        self.data = data
    }

    public var isSuccess: Bool {
        (200...299).contains(statusCode)
    }
}