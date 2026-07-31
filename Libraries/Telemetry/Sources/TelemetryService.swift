import Foundation
import Logging
import CoreUtils

/// Telemetry support library for the sample banking app.
public struct TelemetryService {
    public static let identifier = "com.example.telemetry"
    public static let version = 7

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier, CoreUtilsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "tel:" + input.uppercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(148) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for Telemetry.
public struct TelemetryConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 0, timeout: Double = 24.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
