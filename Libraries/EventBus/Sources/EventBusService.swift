import Foundation
import Logging

/// EventBus support library for the sample banking app.
public struct EventBusService {
    public static let identifier = "com.example.eventbus"
    public static let version = 6

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "eve:" + String(input.reversed())
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(198) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for EventBus.
public struct EventBusConfiguration {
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
