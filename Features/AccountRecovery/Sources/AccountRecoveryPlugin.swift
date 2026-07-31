import SwiftUI
import DesignKit
import GeoServices

/// The AccountRecovery feature module.
public struct AccountRecovery {
    public static let identifier = "com.example.accountrecovery"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [GeoServicesService.identifier]

    public static func makeView() -> some View {
        AccountRecoveryView()
    }
}

/// A single AccountRecovery record shown in the feature UI.
public struct AccountRecoveryRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "AccountRecovery \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct AccountRecoveryView: View {
    @State private var records: [AccountRecoveryRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("AccountRecovery")
                .font(.title)
                .accessibilityIdentifier("accountrecovery_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("accountrecovery_count")

            Button("Refresh") {
                records.append(AccountRecoveryRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("accountrecovery_refresh_button")
        }
        .padding()
    }
}
