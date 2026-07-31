import SwiftUI
import DesignKit
import Networking
import Formatting
import Analytics

/// The Loans feature module.
public struct Loans {
    public static let identifier = "com.example.loans"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", FormattingService.identifier, AnalyticsService.identifier]

    public static func makeView() -> some View {
        LoansView()
    }
}

/// A single Loans record shown in the feature UI.
public struct LoansRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Loans \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct LoansView: View {
    @State private var records: [LoansRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Loans")
                .font(.title)
                .accessibilityIdentifier("loans_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("loans_count")

            Button("Refresh") {
                records.append(LoansRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("loans_refresh_button")
        }
        .padding()
    }
}
