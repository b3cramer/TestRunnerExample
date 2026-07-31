import Foundation
import AppConfig
import Analytics

/// RemoteConfig support library for the sample banking app.
public struct RemoteConfigService {
    public static let identifier = "com.example.remoteconfig"
    public static let version = 4

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [AppConfigService.identifier, AnalyticsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        input + ":rem"
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(831) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for RemoteConfig.
public struct RemoteConfigConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 3, timeout: Double = 26.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
