import SwiftUI
import DesignKit
import CrashReporting
import EventBus

/// The Surveys feature module.
public struct Surveys {
    public static let identifier = "com.example.surveys"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [CrashReportingService.identifier, EventBusService.identifier]

    public static func makeView() -> some View {
        SurveysView()
    }
}

/// A single Surveys record shown in the feature UI.
public struct SurveysRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Surveys \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct SurveysView: View {
    @State private var records: [SurveysRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Surveys")
                .font(.title)
                .accessibilityIdentifier("surveys_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("surveys_count")

            Button("Refresh") {
                records.append(SurveysRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("surveys_refresh_button")
        }
        .padding()
    }
}
