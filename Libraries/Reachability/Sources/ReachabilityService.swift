import Foundation
import Logging

/// Reachability support library for the sample banking app.
public struct ReachabilityService {
    public static let identifier = "com.example.reachability"
    public static let version = 5

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        input + ":rea"
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(971) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for Reachability.
public struct ReachabilityConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 1, timeout: Double = 16.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
