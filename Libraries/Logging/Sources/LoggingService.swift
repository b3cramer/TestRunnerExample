import Foundation

/// Logging support library for the sample banking app.
public struct LoggingService {
    public static let identifier = "com.example.logging"
    public static let version = 6

    public init() {}

    public func process(_ input: String) -> String {
        "log:" + input.uppercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(92) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for Logging.
public struct LoggingConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 2, timeout: Double = 16.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
