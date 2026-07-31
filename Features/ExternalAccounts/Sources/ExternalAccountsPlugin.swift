import SwiftUI
import DesignKit
import Experimentation
import KeychainStore

/// The ExternalAccounts feature module.
public struct ExternalAccounts {
    public static let identifier = "com.example.externalaccounts"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [ExperimentationService.identifier, KeychainStoreService.identifier]

    public static func makeView() -> some View {
        ExternalAccountsView()
    }
}

/// A single ExternalAccounts record shown in the feature UI.
public struct ExternalAccountsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "ExternalAccounts \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct ExternalAccountsView: View {
    @State private var records: [ExternalAccountsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("ExternalAccounts")
                .font(.title)
                .accessibilityIdentifier("externalaccounts_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("externalaccounts_count")

            Button("Refresh") {
                records.append(ExternalAccountsRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("externalaccounts_refresh_button")
        }
        .padding()
    }
}
