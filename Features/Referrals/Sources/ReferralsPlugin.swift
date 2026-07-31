import SwiftUI
import DesignKit
import Networking
import ABTesting

/// The Referrals feature module.
public struct Referrals {
    public static let identifier = "com.example.referrals"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", ABTestingService.identifier]

    public static func makeView() -> some View {
        ReferralsView()
    }
}

/// A single Referrals record shown in the feature UI.
public struct ReferralsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Referrals \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct ReferralsView: View {
    @State private var records: [ReferralsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Referrals")
                .font(.title)
                .accessibilityIdentifier("referrals_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("referrals_count")

            Button("Refresh") {
                records.append(ReferralsRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("referrals_refresh_button")
        }
        .padding()
    }
}
