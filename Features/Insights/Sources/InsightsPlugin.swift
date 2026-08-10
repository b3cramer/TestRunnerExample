import SwiftUI
import DesignKit
import Analytics
import Formatting
import Activity

/// The Insights feature module.
public struct Insights {
    public static let identifier = "com.example.insights"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AnalyticsService.identifier, FormattingService.identifier]

    /// Feature modules this one links against.
    public static let linkedModules: [String] = [Activity.identifier]

    public static func makeView() -> some View {
        InsightsView()
    }
}

/// A single Insights record shown in the feature UI.
public struct InsightsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Insights \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct InsightsView: View {
    @State private var records: [InsightsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Insights")
                .font(.title)
                .accessibilityIdentifier("insights_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("insights_count")

            Button("Refresh") {
                records.append(InsightsRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("insights_refresh_button")
        }
        .padding()
    }
}
