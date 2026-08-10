import Foundation
import AuditLog
import Analytics

/// FraudSignals support library for the sample banking app.
public struct FraudSignalsService {
    public static let identifier = "com.example.fraudsignals"
    public static let version = 6

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [AuditLogService.identifier, AnalyticsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "fra:" + String(input.reversed())
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(542) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for FraudSignals.
public struct FraudSignalsConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 2, timeout: Double = 1.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
