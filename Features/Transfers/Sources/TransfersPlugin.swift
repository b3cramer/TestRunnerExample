import SwiftUI
import DesignKit
import Networking
import Formatting
import Accounts

/// The Transfers feature module.
public struct Transfers {
    public static let identifier = "com.example.transfers"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", FormattingService.identifier]

    /// Feature modules this one links against.
    public static let linkedModules: [String] = [Accounts.identifier]

    public static func makeView() -> some View {
        TransfersView()
    }
}

/// A single Transfers record shown in the feature UI.
public struct TransfersRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Transfers \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct TransfersView: View {
    @State private var records: [TransfersRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Transfers")
                .font(.title)
                .accessibilityIdentifier("transfers_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("transfers_count")

            Button("Refresh") {
                records.append(TransfersRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("transfers_refresh_button")
        }
        .padding()
    }
}
