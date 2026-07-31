import Foundation
import MediaCapture
import Logging

/// DocumentScanner support library for the sample banking app.
public struct DocumentScannerService {
    public static let identifier = "com.example.documentscanner"
    public static let version = 8

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [MediaCaptureService.identifier, LoggingService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "doc:" + input.uppercased()
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(412) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for DocumentScanner.
public struct DocumentScannerConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 4, timeout: Double = 26.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
