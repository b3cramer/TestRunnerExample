import Foundation
import Logging

/// PermissionsKit support library for the sample banking app.
public struct PermissionsKitService {
    public static let identifier = "com.example.permissionskit"
    public static let version = 2

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "per:" + input.lowercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(765) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for PermissionsKit.
public struct PermissionsKitConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 1, timeout: Double = 13.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
