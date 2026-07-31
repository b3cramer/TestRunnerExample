import Foundation
import CoreUtils

/// PDFRendering support library for the sample banking app.
public struct PDFRenderingService {
    public static let identifier = "com.example.pdfrendering"
    public static let version = 9

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [CoreUtilsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "pdf:" + String(input.reversed())
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(602) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for PDFRendering.
public struct PDFRenderingConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 2, timeout: Double = 1.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
