import Foundation
import Telemetry

/// PerfMonitor support library for the sample banking app.
public struct PerfMonitorService {
    public static let identifier = "com.example.perfmonitor"
    public static let version = 9

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [TelemetryService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        input + ":per"
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(919) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for PerfMonitor.
public struct PerfMonitorConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 5, timeout: Double = 30.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
