import SwiftUI
import DesignKit
import Crypto
import Persistence
import Cards

/// The Wallet feature module.
public struct Wallet {
    public static let identifier = "com.example.wallet"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [CryptoService.identifier, PersistenceService.identifier]

    /// Feature modules this one links against.
    public static let linkedModules: [String] = [Cards.identifier]

    public static func makeView() -> some View {
        WalletView()
    }
}

/// A single Wallet record shown in the feature UI.
public struct WalletRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Wallet \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct WalletView: View {
    @State private var records: [WalletRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Wallet")
                .font(.title)
                .accessibilityIdentifier("wallet_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("wallet_count")

            Button("Refresh") {
                records.append(WalletRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("wallet_refresh_button")
        }
        .padding()
    }
}
