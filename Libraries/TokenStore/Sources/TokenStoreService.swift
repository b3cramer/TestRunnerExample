import Foundation
import KeychainStore
import Crypto

/// TokenStore support library for the sample banking app.
public struct TokenStoreService {
    public static let identifier = "com.example.tokenstore"
    public static let version = 9

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [KeychainStoreService.identifier, CryptoService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        input + ":tok"
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(803) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for TokenStore.
public struct TokenStoreConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 5, timeout: Double = 12.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
