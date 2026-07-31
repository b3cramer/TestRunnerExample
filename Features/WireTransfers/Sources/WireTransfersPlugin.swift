import SwiftUI
import DesignKit
import Experimentation
import KeychainStore
import Persistence

/// The WireTransfers feature module.
public struct WireTransfers {
    public static let identifier = "com.example.wiretransfers"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [ExperimentationService.identifier, KeychainStoreService.identifier, PersistenceService.identifier]

    public static func makeView() -> some View {
        WireTransfersView()
    }
}

/// A single WireTransfers record shown in the feature UI.
public struct WireTransfersRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "WireTransfers \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct WireTransfersView: View {
    @State private var records: [WireTransfersRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("WireTransfers")
                .font(.title)
                .accessibilityIdentifier("wiretransfers_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("wiretransfers_count")

            Button("Refresh") {
                records.append(WireTransfersRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("wiretransfers_refresh_button")
        }
        .padding()
    }
}
