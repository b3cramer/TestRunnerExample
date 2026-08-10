import Foundation
import Validation

/// Sanitization support library for the sample banking app.
public struct SanitizationService {
    public static let identifier = "com.example.sanitization"
    public static let version = 2

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [ValidationService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        input + ":san"
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(207) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for Sanitization.
public struct SanitizationConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 1, timeout: Double = 4.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
