import SwiftUI
import DesignKit
import Networking
import Persistence

/// The Cards feature module.
public struct Cards {
    public static let identifier = "com.example.cards"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", PersistenceService.identifier]

    public static func makeView() -> some View {
        CardsView()
    }
}

/// A single Cards record shown in the feature UI.
public struct CardsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Cards \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct CardsView: View {
    @State private var records: [CardsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Cards")
                .font(.title)
                .accessibilityIdentifier("cards_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("cards_count")

            Button("Refresh") {
                records.append(CardsRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("cards_refresh_button")
        }
        .padding()
    }
}
