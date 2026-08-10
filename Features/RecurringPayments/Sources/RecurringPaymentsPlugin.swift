import SwiftUI
import DesignKit
import BiometricAuth
import DeviceInfo
import Validation

/// The RecurringPayments feature module.
public struct RecurringPayments {
    public static let identifier = "com.example.recurringpayments"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [BiometricAuthService.identifier, DeviceInfoService.identifier, ValidationService.identifier]

    public static func makeView() -> some View {
        RecurringPaymentsView()
    }
}

/// A single RecurringPayments record shown in the feature UI.
public struct RecurringPaymentsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "RecurringPayments \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct RecurringPaymentsView: View {
    @State private var records: [RecurringPaymentsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("RecurringPayments")
                .font(.title)
                .accessibilityIdentifier("recurringpayments_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("recurringpayments_count")

            Button("Refresh") {
                records.append(RecurringPaymentsRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("recurringpayments_refresh_button")
        }
        .padding()
    }
}
