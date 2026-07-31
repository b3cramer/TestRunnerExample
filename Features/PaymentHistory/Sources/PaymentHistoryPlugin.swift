import SwiftUI
import DesignKit
import DatabaseCore
import FeatureFlags
import Payments

/// The PaymentHistory feature module.
public struct PaymentHistory {
    public static let identifier = "com.example.paymenthistory"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [DatabaseCoreService.identifier, FeatureFlagsService.identifier]

    /// Feature modules this one links against.
    public static let linkedModules: [String] = [Payments.identifier]

    public static func makeView() -> some View {
        PaymentHistoryView()
    }
}

/// A single PaymentHistory record shown in the feature UI.
public struct PaymentHistoryRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "PaymentHistory \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct PaymentHistoryView: View {
    @State private var records: [PaymentHistoryRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("PaymentHistory")
                .font(.title)
                .accessibilityIdentifier("paymenthistory_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("paymenthistory_count")

            Button("Refresh") {
                records.append(PaymentHistoryRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("paymenthistory_refresh_button")
        }
        .padding()
    }
}
