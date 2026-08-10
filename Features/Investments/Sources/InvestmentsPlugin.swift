import SwiftUI
import DesignKit
import Networking
import Formatting

/// The Investments feature module.
public struct Investments {
    public static let identifier = "com.example.investments"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", FormattingService.identifier]

    public static func makeView() -> some View {
        InvestmentsView()
    }
}

/// A single Investments record shown in the feature UI.
public struct InvestmentsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Investments \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct InvestmentsView: View {
    @State private var records: [InvestmentsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Investments")
                .font(.title)
                .accessibilityIdentifier("investments_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("investments_count")

            Button("Refresh") {
                records.append(InvestmentsRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("investments_refresh_button")
        }
        .padding()
    }
}
