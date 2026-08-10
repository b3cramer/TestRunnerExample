import SwiftUI
import DesignKit
import PDFRendering
import RemoteConfig
import TokenStore

/// The P2PTransfers feature module.
public struct P2PTransfers {
    public static let identifier = "com.example.p2ptransfers"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [PDFRenderingService.identifier, RemoteConfigService.identifier, TokenStoreService.identifier]

    public static func makeView() -> some View {
        P2PTransfersView()
    }
}

/// A single P2PTransfers record shown in the feature UI.
public struct P2PTransfersRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "P2PTransfers \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct P2PTransfersView: View {
    @State private var records: [P2PTransfersRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("P2PTransfers")
                .font(.title)
                .accessibilityIdentifier("p2ptransfers_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("p2ptransfers_count")

            Button("Refresh") {
                records.append(P2PTransfersRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("p2ptransfers_refresh_button")
        }
        .padding()
    }
}
