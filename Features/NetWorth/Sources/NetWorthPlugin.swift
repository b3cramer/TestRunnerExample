import SwiftUI
import DesignKit
import Persistence
import SessionKit

/// The NetWorth feature module.
public struct NetWorth {
    public static let identifier = "com.example.networth"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [PersistenceService.identifier, SessionKitService.identifier]

    public static func makeView() -> some View {
        NetWorthView()
    }
}

/// A single NetWorth record shown in the feature UI.
public struct NetWorthRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "NetWorth \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct NetWorthView: View {
    @State private var records: [NetWorthRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("NetWorth")
                .font(.title)
                .accessibilityIdentifier("networth_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("networth_count")

            Button("Refresh") {
                records.append(NetWorthRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("networth_refresh_button")
        }
        .padding()
    }
}
