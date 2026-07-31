import SwiftUI
import DesignKit
import RemoteConfig
import TokenStore

/// The CreditScore feature module.
public struct CreditScore {
    public static let identifier = "com.example.creditscore"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [RemoteConfigService.identifier, TokenStoreService.identifier]

    public static func makeView() -> some View {
        CreditScoreView()
    }
}

/// A single CreditScore record shown in the feature UI.
public struct CreditScoreRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "CreditScore \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct CreditScoreView: View {
    @State private var records: [CreditScoreRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("CreditScore")
                .font(.title)
                .accessibilityIdentifier("creditscore_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("creditscore_count")

            Button("Refresh") {
                records.append(CreditScoreRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("creditscore_refresh_button")
        }
        .padding()
    }
}
