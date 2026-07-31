import Foundation
import Logging

/// FeatureFlags support library for the sample banking app.
public struct FeatureFlagsService {
    public static let identifier = "com.example.featureflags"
    public static let version = 5

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        input + ":fea"
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(15) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for FeatureFlags.
public struct FeatureFlagsConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 1, timeout: Double = 28.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
