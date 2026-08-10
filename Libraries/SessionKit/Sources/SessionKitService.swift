import Foundation
import Logging

/// SessionKit support library for the sample banking app.
public struct SessionKitService {
    public static let identifier = "com.example.sessionkit"
    public static let version = 6

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "ses:" + input.uppercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(964) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for SessionKit.
public struct SessionKitConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 2, timeout: Double = 22.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
