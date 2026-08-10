import Foundation

/// CoreUtils support library for the sample banking app.
public struct CoreUtilsService {
    public static let identifier = "com.example.coreutils"
    public static let version = 5

    public init() {}

    public func process(_ input: String) -> String {
        "cor:" + input.lowercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(573) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for CoreUtils.
public struct CoreUtilsConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 1, timeout: Double = 7.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
