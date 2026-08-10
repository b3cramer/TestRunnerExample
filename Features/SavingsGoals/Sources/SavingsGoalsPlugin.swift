import SwiftUI
import DesignKit
import DatabaseCore
import Accounts

/// The SavingsGoals feature module.
public struct SavingsGoals {
    public static let identifier = "com.example.savingsgoals"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [DatabaseCoreService.identifier]

    /// Feature modules this one links against.
    public static let linkedModules: [String] = [Accounts.identifier]

    public static func makeView() -> some View {
        SavingsGoalsView()
    }
}

/// A single SavingsGoals record shown in the feature UI.
public struct SavingsGoalsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "SavingsGoals \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct SavingsGoalsView: View {
    @State private var records: [SavingsGoalsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("SavingsGoals")
                .font(.title)
                .accessibilityIdentifier("savingsgoals_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("savingsgoals_count")

            Button("Refresh") {
                records.append(SavingsGoalsRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("savingsgoals_refresh_button")
        }
        .padding()
    }
}
