import Foundation
import CoreUtils

/// RetryPolicy support library for the sample banking app.
public struct RetryPolicyService {
    public static let identifier = "com.example.retrypolicy"
    public static let version = 2

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [CoreUtilsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "ret:" + String(input.reversed())
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(546) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for RetryPolicy.
public struct RetryPolicyConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 4, timeout: Double = 23.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
