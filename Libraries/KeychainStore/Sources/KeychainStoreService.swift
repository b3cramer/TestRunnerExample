import Foundation
import Logging

/// KeychainStore support library for the sample banking app.
public struct KeychainStoreService {
    public static let identifier = "com.example.keychainstore"
    public static let version = 5

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "key:" + input.lowercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(921) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for KeychainStore.
public struct KeychainStoreConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 1, timeout: Double = 1.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
