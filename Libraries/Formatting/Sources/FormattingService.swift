import Foundation
import CoreUtils

/// Formatting support library for the sample banking app.
public struct FormattingService {
    public static let identifier = "com.example.formatting"
    public static let version = 9

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [CoreUtilsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        input + ":for"
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(551) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for Formatting.
public struct FormattingConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 5, timeout: Double = 6.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
