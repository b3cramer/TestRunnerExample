import SwiftUI
import DesignKit
import Networking
import Persistence

/// The Subscriptions feature module.
public struct Subscriptions {
    public static let identifier = "com.example.subscriptions"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", PersistenceService.identifier]

    public static func makeView() -> some View {
        SubscriptionsView()
    }
}

/// A single Subscriptions record shown in the feature UI.
public struct SubscriptionsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Subscriptions \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct SubscriptionsView: View {
    @State private var records: [SubscriptionsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Subscriptions")
                .font(.title)
                .accessibilityIdentifier("subscriptions_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("subscriptions_count")

            Button("Refresh") {
                records.append(SubscriptionsRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("subscriptions_refresh_button")
        }
        .padding()
    }
}
