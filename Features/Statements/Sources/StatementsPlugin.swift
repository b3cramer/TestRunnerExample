import SwiftUI
import DesignKit
import Networking
import Formatting
import Persistence

/// The Statements feature module.
public struct Statements {
    public static let identifier = "com.example.statements"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", FormattingService.identifier, PersistenceService.identifier]

    public static func makeView() -> some View {
        StatementsView()
    }
}

/// A single Statements record shown in the feature UI.
public struct StatementsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Statements \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct StatementsView: View {
    @State private var records: [StatementsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Statements")
                .font(.title)
                .accessibilityIdentifier("statements_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("statements_count")

            Button("Refresh") {
                records.append(StatementsRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("statements_refresh_button")
        }
        .padding()
    }
}
