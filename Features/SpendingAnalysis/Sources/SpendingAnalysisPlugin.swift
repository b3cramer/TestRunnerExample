import SwiftUI
import DesignKit
import DiskCache
import FraudSignals

/// The SpendingAnalysis feature module.
public struct SpendingAnalysis {
    public static let identifier = "com.example.spendinganalysis"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [DiskCacheService.identifier, FraudSignalsService.identifier]

    public static func makeView() -> some View {
        SpendingAnalysisView()
    }
}

/// A single SpendingAnalysis record shown in the feature UI.
public struct SpendingAnalysisRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "SpendingAnalysis \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct SpendingAnalysisView: View {
    @State private var records: [SpendingAnalysisRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("SpendingAnalysis")
                .font(.title)
                .accessibilityIdentifier("spendinganalysis_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("spendinganalysis_count")

            Button("Refresh") {
                records.append(SpendingAnalysisRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("spendinganalysis_refresh_button")
        }
        .padding()
    }
}
