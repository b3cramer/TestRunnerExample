import Foundation
import CoreUtils

/// DeviceInfo support library for the sample banking app.
public struct DeviceInfoService {
    public static let identifier = "com.example.deviceinfo"
    public static let version = 8

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [CoreUtilsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "dev:" + String(input.reversed())
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(618) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for DeviceInfo.
public struct DeviceInfoConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 4, timeout: Double = 29.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
