import Foundation
import CoreUtils

/// Validation support library for the sample banking app.
public struct ValidationService {
    public static let identifier = "com.example.validation"
    public static let version = 2

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [CoreUtilsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "val:" + input.lowercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(201) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for Validation.
public struct ValidationConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 1, timeout: Double = 1.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
