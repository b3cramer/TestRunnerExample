import Foundation
import CoreUtils

/// Localization support library for the sample banking app.
public struct LocalizationService {
    public static let identifier = "com.example.localization"
    public static let version = 2

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [CoreUtilsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        input + ":loc"
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(543) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for Localization.
public struct LocalizationConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 1, timeout: Double = 22.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
