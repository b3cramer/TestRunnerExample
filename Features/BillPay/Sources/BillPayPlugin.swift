import SwiftUI
import DesignKit
import ChartRendering

/// The BillPay feature module.
public struct BillPay {
    public static let identifier = "com.example.billpay"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [ChartRenderingService.identifier]

    public static func makeView() -> some View {
        BillPayView()
    }
}

/// A single BillPay record shown in the feature UI.
public struct BillPayRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "BillPay \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct BillPayView: View {
    @State private var records: [BillPayRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("BillPay")
                .font(.title)
                .accessibilityIdentifier("billpay_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("billpay_count")

            Button("Refresh") {
                records.append(BillPayRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("billpay_refresh_button")
        }
        .padding()
    }
}
