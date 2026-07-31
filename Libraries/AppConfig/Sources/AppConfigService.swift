import Foundation
import Logging

/// AppConfig support library for the sample banking app.
public struct AppConfigService {
    public static let identifier = "com.example.appconfig"
    public static let version = 8

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "app:" + input.uppercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(188) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for AppConfig.
public struct AppConfigConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 4, timeout: Double = 14.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
