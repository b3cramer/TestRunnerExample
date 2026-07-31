import Foundation
import Logging
import Analytics

/// PushMessaging support library for the sample banking app.
public struct PushMessagingService {
    public static let identifier = "com.example.pushmessaging"
    public static let version = 7

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier, AnalyticsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        input + ":pus"
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(915) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for PushMessaging.
public struct PushMessagingConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 3, timeout: Double = 8.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
