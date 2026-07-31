import SwiftUI
import DesignKit
import KeychainStore

/// The ACHTransfers feature module.
public struct ACHTransfers {
    public static let identifier = "com.example.achtransfers"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [KeychainStoreService.identifier]

    public static func makeView() -> some View {
        ACHTransfersView()
    }
}

/// A single ACHTransfers record shown in the feature UI.
public struct ACHTransfersRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "ACHTransfers \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct ACHTransfersView: View {
    @State private var records: [ACHTransfersRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("ACHTransfers")
                .font(.title)
                .accessibilityIdentifier("achtransfers_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("achtransfers_count")

            Button("Refresh") {
                records.append(ACHTransfersRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("achtransfers_refresh_button")
        }
        .padding()
    }
}
