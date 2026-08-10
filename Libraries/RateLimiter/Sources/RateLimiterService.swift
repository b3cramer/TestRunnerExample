import Foundation
import CoreUtils

/// RateLimiter support library for the sample banking app.
public struct RateLimiterService {
    public static let identifier = "com.example.ratelimiter"
    public static let version = 7

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [CoreUtilsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "rat:" + input.lowercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(581) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for RateLimiter.
public struct RateLimiterConfiguration {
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
