import SwiftUI
import DesignKit
import Networking
import PermissionsKit
import Sanitization

/// The CheckDeposit feature module.
public struct CheckDeposit {
    public static let identifier = "com.example.checkdeposit"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", PermissionsKitService.identifier, SanitizationService.identifier]

    public static func makeView() -> some View {
        CheckDepositView()
    }
}

/// A single CheckDeposit record shown in the feature UI.
public struct CheckDepositRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "CheckDeposit \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct CheckDepositView: View {
    @State private var records: [CheckDepositRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("CheckDeposit")
                .font(.title)
                .accessibilityIdentifier("checkdeposit_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("checkdeposit_count")

            Button("Refresh") {
                records.append(CheckDepositRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("checkdeposit_refresh_button")
        }
        .padding()
    }
}
