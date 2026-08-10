import Foundation
import FeatureFlags
import Analytics

/// ABTesting support library for the sample banking app.
public struct ABTestingService {
    public static let identifier = "com.example.abtesting"
    public static let version = 4

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [FeatureFlagsService.identifier, AnalyticsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "abt:" + input.lowercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(121) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for ABTesting.
public struct ABTestingConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 3, timeout: Double = 11.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
