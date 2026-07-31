import Foundation
import Logging
import CoreUtils

/// DatabaseCore support library for the sample banking app.
public struct DatabaseCoreService {
    public static let identifier = "com.example.databasecore"
    public static let version = 5

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier, CoreUtilsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        input + ":dat"
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(627) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for DatabaseCore.
public struct DatabaseCoreConfiguration {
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
