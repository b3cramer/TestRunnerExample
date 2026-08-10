import SwiftUI
import DesignKit
import DeviceInfo
import Formatting
import MediaCapture

/// The DebtPayoff feature module.
public struct DebtPayoff {
    public static let identifier = "com.example.debtpayoff"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [DeviceInfoService.identifier, FormattingService.identifier, MediaCaptureService.identifier]

    public static func makeView() -> some View {
        DebtPayoffView()
    }
}

/// A single DebtPayoff record shown in the feature UI.
public struct DebtPayoffRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "DebtPayoff \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct DebtPayoffView: View {
    @State private var records: [DebtPayoffRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("DebtPayoff")
                .font(.title)
                .accessibilityIdentifier("debtpayoff_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("debtpayoff_count")

            Button("Refresh") {
                records.append(DebtPayoffRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("debtpayoff_refresh_button")
        }
        .padding()
    }
}
