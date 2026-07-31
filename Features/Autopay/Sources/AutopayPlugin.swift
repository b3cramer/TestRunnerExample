import SwiftUI
import DesignKit
import FeatureRouter
import Logging
import RateLimiter

/// The Autopay feature module.
public struct Autopay {
    public static let identifier = "com.example.autopay"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [FeatureRouterService.identifier, LoggingService.identifier, RateLimiterService.identifier]

    public static func makeView() -> some View {
        AutopayView()
    }
}

/// A single Autopay record shown in the feature UI.
public struct AutopayRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Autopay \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct AutopayView: View {
    @State private var records: [AutopayRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Autopay")
                .font(.title)
                .accessibilityIdentifier("autopay_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("autopay_count")

            Button("Refresh") {
                records.append(AutopayRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("autopay_refresh_button")
        }
        .padding()
    }
}
