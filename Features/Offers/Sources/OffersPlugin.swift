import SwiftUI
import DesignKit
import ABTesting
import Analytics

/// The Offers feature module.
public struct Offers {
    public static let identifier = "com.example.offers"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [ABTestingService.identifier, AnalyticsService.identifier]

    public static func makeView() -> some View {
        OffersView()
    }
}

/// A single Offers record shown in the feature UI.
public struct OffersRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Offers \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct OffersView: View {
    @State private var records: [OffersRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Offers")
                .font(.title)
                .accessibilityIdentifier("offers_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("offers_count")

            Button("Refresh") {
                records.append(OffersRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("offers_refresh_button")
        }
        .padding()
    }
}
