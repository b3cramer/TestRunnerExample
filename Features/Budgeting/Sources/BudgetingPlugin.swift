import SwiftUI
import DesignKit
import Persistence
import Formatting

/// The Budgeting feature module.
public struct Budgeting {
    public static let identifier = "com.example.budgeting"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [PersistenceService.identifier, FormattingService.identifier]

    public static func makeView() -> some View {
        BudgetingView()
    }
}

/// A single Budgeting record shown in the feature UI.
public struct BudgetingRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Budgeting \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct BudgetingView: View {
    @State private var records: [BudgetingRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Budgeting")
                .font(.title)
                .accessibilityIdentifier("budgeting_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("budgeting_count")

            Button("Refresh") {
                records.append(BudgetingRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("budgeting_refresh_button")
        }
        .padding()
    }
}
