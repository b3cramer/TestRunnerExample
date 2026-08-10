import Foundation
import DeepLinking
import Logging

/// FeatureRouter support library for the sample banking app.
public struct FeatureRouterService {
    public static let identifier = "com.example.featurerouter"
    public static let version = 2

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [DeepLinkingService.identifier, LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "fea:" + String(input.reversed())
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(890) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for FeatureRouter.
public struct FeatureRouterConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 4, timeout: Double = 5.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
