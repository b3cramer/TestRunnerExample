import SwiftUI
import DesignKit
import Networking
import Persistence
import Formatting

/// The Accounts feature module.
public struct Accounts {
    public static let identifier = "com.example.accounts"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", PersistenceService.identifier, FormattingService.identifier]

    public static func makeView() -> some View {
        AccountsView()
    }
}

/// A single Accounts record shown in the feature UI.
public struct AccountsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Accounts \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct AccountsView: View {
    @State private var records: [AccountsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Accounts")
                .font(.title)
                .accessibilityIdentifier("accounts_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("accounts_count")

            Button("Refresh") {
                records.append(AccountsRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("accounts_refresh_button")
        }
        .padding()
    }
}
