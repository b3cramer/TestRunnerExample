import Foundation
import Logging

/// Persistence support library for the sample banking app.
public struct PersistenceService {
    public static let identifier = "com.example.persistence"
    public static let version = 1

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "per:" + input.uppercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(916) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for Persistence.
public struct PersistenceConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 0, timeout: Double = 18.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
