import SwiftUI
import DesignKit
import ChartRendering
import DiskCache
import FraudSignals

/// The RoundUps feature module.
public struct RoundUps {
    public static let identifier = "com.example.roundups"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [ChartRenderingService.identifier, DiskCacheService.identifier, FraudSignalsService.identifier]

    public static func makeView() -> some View {
        RoundUpsView()
    }
}

/// A single RoundUps record shown in the feature UI.
public struct RoundUpsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "RoundUps \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct RoundUpsView: View {
    @State private var records: [RoundUpsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("RoundUps")
                .font(.title)
                .accessibilityIdentifier("roundups_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("roundups_count")

            Button("Refresh") {
                records.append(RoundUpsRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("roundups_refresh_button")
        }
        .padding()
    }
}
