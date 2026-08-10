import SwiftUI
import DesignKit
import Authentication
import RemoteConfig
import TokenStore

/// The Cashback feature module.
public struct Cashback {
    public static let identifier = "com.example.cashback"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AuthenticationService.identifier, RemoteConfigService.identifier, TokenStoreService.identifier]

    public static func makeView() -> some View {
        CashbackView()
    }
}

/// A single Cashback record shown in the feature UI.
public struct CashbackRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Cashback \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct CashbackView: View {
    @State private var records: [CashbackRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Cashback")
                .font(.title)
                .accessibilityIdentifier("cashback_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("cashback_count")

            Button("Refresh") {
                records.append(CashbackRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("cashback_refresh_button")
        }
        .padding()
    }
}
