import SwiftUI
import DesignKit
import RetryPolicy
import Validation

/// The HomeEquity feature module.
public struct HomeEquity {
    public static let identifier = "com.example.homeequity"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [RetryPolicyService.identifier, ValidationService.identifier]

    public static func makeView() -> some View {
        HomeEquityView()
    }
}

/// A single HomeEquity record shown in the feature UI.
public struct HomeEquityRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "HomeEquity \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct HomeEquityView: View {
    @State private var records: [HomeEquityRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("HomeEquity")
                .font(.title)
                .accessibilityIdentifier("homeequity_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("homeequity_count")

            Button("Refresh") {
                records.append(HomeEquityRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("homeequity_refresh_button")
        }
        .padding()
    }
}
