import Foundation
import Crypto
import Logging

/// Authentication support library for the sample banking app.
public struct AuthenticationService {
    public static let identifier = "com.example.authentication"
    public static let version = 5

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [CryptoService.identifier, LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "aut:" + input.lowercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(125) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for Authentication.
public struct AuthenticationConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 1, timeout: Double = 13.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
