import SwiftUI
import DesignKit
import Reachability

/// The DirectDeposit feature module.
public struct DirectDeposit {
    public static let identifier = "com.example.directdeposit"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [ReachabilityService.identifier]

    public static func makeView() -> some View {
        DirectDepositView()
    }
}

/// A single DirectDeposit record shown in the feature UI.
public struct DirectDepositRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "DirectDeposit \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct DirectDepositView: View {
    @State private var records: [DirectDepositRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("DirectDeposit")
                .font(.title)
                .accessibilityIdentifier("directdeposit_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("directdeposit_count")

            Button("Refresh") {
                records.append(DirectDepositRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("directdeposit_refresh_button")
        }
        .padding()
    }
}
