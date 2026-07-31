import SwiftUI
import DesignKit
import Logging

/// The Mortgage feature module.
public struct Mortgage {
    public static let identifier = "com.example.mortgage"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [LoggingService.identifier]

    public static func makeView() -> some View {
        MortgageView()
    }
}

/// A single Mortgage record shown in the feature UI.
public struct MortgageRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Mortgage \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct MortgageView: View {
    @State private var records: [MortgageRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Mortgage")
                .font(.title)
                .accessibilityIdentifier("mortgage_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("mortgage_count")

            Button("Refresh") {
                records.append(MortgageRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("mortgage_refresh_button")
        }
        .padding()
    }
}
