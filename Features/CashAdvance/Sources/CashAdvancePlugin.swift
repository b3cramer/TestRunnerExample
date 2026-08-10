import SwiftUI
import DesignKit
import DeepLinking
import FeatureRouter
import Logging

/// The CashAdvance feature module.
public struct CashAdvance {
    public static let identifier = "com.example.cashadvance"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [DeepLinkingService.identifier, FeatureRouterService.identifier, LoggingService.identifier]

    public static func makeView() -> some View {
        CashAdvanceView()
    }
}

/// A single CashAdvance record shown in the feature UI.
public struct CashAdvanceRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "CashAdvance \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct CashAdvanceView: View {
    @State private var records: [CashAdvanceRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("CashAdvance")
                .font(.title)
                .accessibilityIdentifier("cashadvance_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("cashadvance_count")

            Button("Refresh") {
                records.append(CashAdvanceRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("cashadvance_refresh_button")
        }
        .padding()
    }
}
