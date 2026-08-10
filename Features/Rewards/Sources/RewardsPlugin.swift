import SwiftUI
import DesignKit
import Networking
import Analytics

/// The Rewards feature module.
public struct Rewards {
    public static let identifier = "com.example.rewards"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", AnalyticsService.identifier]

    public static func makeView() -> some View {
        RewardsView()
    }
}

/// A single Rewards record shown in the feature UI.
public struct RewardsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Rewards \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct RewardsView: View {
    @State private var records: [RewardsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Rewards")
                .font(.title)
                .accessibilityIdentifier("rewards_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("rewards_count")

            Button("Refresh") {
                records.append(RewardsRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("rewards_refresh_button")
        }
        .padding()
    }
}
