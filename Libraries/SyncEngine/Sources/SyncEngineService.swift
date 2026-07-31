import Foundation
import DatabaseCore
import Logging

/// SyncEngine support library for the sample banking app.
public struct SyncEngineService {
    public static let identifier = "com.example.syncengine"
    public static let version = 6

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [DatabaseCoreService.identifier, LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "syn:" + String(input.reversed())
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(658) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for SyncEngine.
public struct SyncEngineConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 2, timeout: Double = 19.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
