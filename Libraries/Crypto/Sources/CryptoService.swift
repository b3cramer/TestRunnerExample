import Foundation
import CoreUtils

/// Crypto support library for the sample banking app.
public struct CryptoService {
    public static let identifier = "com.example.crypto"
    public static let version = 8

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [CoreUtilsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        input + ":cry"
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(243) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for Crypto.
public struct CryptoConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 1, timeout: Double = 22.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
