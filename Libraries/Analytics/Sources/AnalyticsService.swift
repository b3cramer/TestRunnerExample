import Foundation
import Logging
import CoreUtils

/// Analytics support library for the sample banking app.
public struct AnalyticsService {
    public static let identifier = "com.example.analytics"
    public static let version = 6

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier, CoreUtilsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "ana:" + String(input.reversed())
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(130) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for Analytics.
public struct AnalyticsConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 2, timeout: Double = 25.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
