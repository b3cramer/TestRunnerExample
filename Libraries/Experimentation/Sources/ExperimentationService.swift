import Foundation
import FeatureFlags
import Telemetry

/// Experimentation support library for the sample banking app.
public struct ExperimentationService {
    public static let identifier = "com.example.experimentation"
    public static let version = 5

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [FeatureFlagsService.identifier, TelemetryService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "exp:" + input.uppercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(844) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for Experimentation.
public struct ExperimentationConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 4, timeout: Double = 2.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
