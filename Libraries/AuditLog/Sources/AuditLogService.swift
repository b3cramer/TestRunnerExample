import Foundation
import Logging
import Persistence

/// AuditLog support library for the sample banking app.
public struct AuditLogService {
    public static let identifier = "com.example.auditlog"
    public static let version = 6

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier, PersistenceService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "aud:" + input.lowercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(765) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for AuditLog.
public struct AuditLogConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 5, timeout: Double = 3.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
