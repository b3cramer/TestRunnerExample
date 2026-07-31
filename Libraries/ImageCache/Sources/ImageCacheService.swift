import Foundation
import Logging
import Persistence

/// ImageCache support library for the sample banking app.
public struct ImageCacheService {
    public static let identifier = "com.example.imagecache"
    public static let version = 2

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [LoggingService.identifier, PersistenceService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "ima:" + String(input.reversed())
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(614) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for ImageCache.
public struct ImageCacheConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 4, timeout: Double = 17.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
