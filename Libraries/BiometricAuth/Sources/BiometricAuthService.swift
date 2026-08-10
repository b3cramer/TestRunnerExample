import Foundation
import Logging

/// BiometricAuth support library for the sample banking app.
public struct BiometricAuthService {
    public static let identifier = "com.example.biometricauth"
    public static let version = 4

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "bio:" + input.uppercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(712) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for BiometricAuth.
public struct BiometricAuthConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 0, timeout: Double = 6.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
