import Foundation
import PermissionsKit

/// MediaCapture support library for the sample banking app.
public struct MediaCaptureService {
    public static let identifier = "com.example.mediacapture"
    public static let version = 1

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [PermissionsKitService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "med:" + input.lowercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(53) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for MediaCapture.
public struct MediaCaptureConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 3, timeout: Double = 17.0) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
