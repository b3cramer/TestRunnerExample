import SwiftUI
import DesignKit
import Crypto
import Experimentation
import KeychainStore

/// The QuickActions feature module.
public struct QuickActions {
    public static let identifier = "com.example.quickactions"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [CryptoService.identifier, ExperimentationService.identifier, KeychainStoreService.identifier]

    public static func makeView() -> some View {
        QuickActionsView()
    }
}

/// A single QuickActions record shown in the feature UI.
public struct QuickActionsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "QuickActions \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct QuickActionsView: View {
    @State private var records: [QuickActionsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("QuickActions")
                .font(.title)
                .accessibilityIdentifier("quickactions_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("quickactions_count")

            Button("Refresh") {
                records.append(QuickActionsRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("quickactions_refresh_button")
        }
        .padding()
    }
}
