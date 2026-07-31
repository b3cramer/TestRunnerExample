import Foundation
import Logging

/// DeepLinking support library for the sample banking app.
public struct DeepLinkingService {
    public static let identifier = "com.example.deeplinking"
    public static let version = 5

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        input + ":dee"
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(491) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for DeepLinking.
public struct DeepLinkingConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 1, timeout: Double = 16.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
