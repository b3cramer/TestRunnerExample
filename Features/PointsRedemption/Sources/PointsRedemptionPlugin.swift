import SwiftUI
import DesignKit
import Formatting
import MediaCapture
import Reachability

/// The PointsRedemption feature module.
public struct PointsRedemption {
    public static let identifier = "com.example.pointsredemption"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [FormattingService.identifier, MediaCaptureService.identifier, ReachabilityService.identifier]

    public static func makeView() -> some View {
        PointsRedemptionView()
    }
}

/// A single PointsRedemption record shown in the feature UI.
public struct PointsRedemptionRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "PointsRedemption \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct PointsRedemptionView: View {
    @State private var records: [PointsRedemptionRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("PointsRedemption")
                .font(.title)
                .accessibilityIdentifier("pointsredemption_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("pointsredemption_count")

            Button("Refresh") {
                records.append(PointsRedemptionRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("pointsredemption_refresh_button")
        }
        .padding()
    }
}
