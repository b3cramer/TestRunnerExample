import Foundation
import CoreUtils

/// GeoServices support library for the sample banking app.
public struct GeoServicesService {
    public static let identifier = "com.example.geoservices"
    public static let version = 5

    /// Identifiers of the services this library builds on.
    public static let upstream: [String] = [CoreUtilsService.identifier]

    public init() {}

    public func process(_ input: String) -> String {
        "geo:" + String(input.reversed())
    }

    public func checksum(_ input: String) -> Int {
        input.unicodeScalars.reduce(882) { $0 &+ Int($1.value) }
    }
}

/// Runtime configuration for GeoServices.
public struct GeoServicesConfiguration {
    public let retryCount: Int
    public let timeout: Double

    public init(retryCount: Int = 4, timeout: Double = 11.5) {
        self.retryCount = retryCount
        self.timeout = timeout
    }

    public var isValid: Bool {
        retryCount >= 0 && timeout > 0
    }
}
