import SwiftUI
import DesignKit
import KeychainStore

/// The BalanceTransfers feature module.
public struct BalanceTransfers {
    public static let identifier = "com.example.balancetransfers"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [KeychainStoreService.identifier]

    public static func makeView() -> some View {
        BalanceTransfersView()
    }
}

/// A single BalanceTransfers record shown in the feature UI.
public struct BalanceTransfersRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "BalanceTransfers \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct BalanceTransfersView: View {
    @State private var records: [BalanceTransfersRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("BalanceTransfers")
                .font(.title)
                .accessibilityIdentifier("balancetransfers_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("balancetransfers_count")

            Button("Refresh") {
                records.append(BalanceTransfersRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("balancetransfers_refresh_button")
        }
        .padding()
    }
}
