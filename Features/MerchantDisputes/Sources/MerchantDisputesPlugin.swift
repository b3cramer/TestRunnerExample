import SwiftUI
import DesignKit
import Analytics
import CrashReporting
import SyncEngine

/// The MerchantDisputes feature module.
public struct MerchantDisputes {
    public static let identifier = "com.example.merchantdisputes"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AnalyticsService.identifier, CrashReportingService.identifier, SyncEngineService.identifier]

    public static func makeView() -> some View {
        MerchantDisputesView()
    }
}

/// A single MerchantDisputes record shown in the feature UI.
public struct MerchantDisputesRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "MerchantDisputes \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct MerchantDisputesView: View {
    @State private var records: [MerchantDisputesRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("MerchantDisputes")
                .font(.title)
                .accessibilityIdentifier("merchantdisputes_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("merchantdisputes_count")

            Button("Refresh") {
                records.append(MerchantDisputesRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("merchantdisputes_refresh_button")
        }
        .padding()
    }
}
