import SwiftUI
import DesignKit
import PushMessaging
import Localization

/// The Alerts feature module.
public struct Alerts {
    public static let identifier = "com.example.alerts"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [PushMessagingService.identifier, LocalizationService.identifier]

    public static func makeView() -> some View {
        AlertsView()
    }
}

/// A single Alerts record shown in the feature UI.
public struct AlertsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Alerts \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct AlertsView: View {
    @State private var records: [AlertsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Alerts")
                .font(.title)
                .accessibilityIdentifier("alerts_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("alerts_count")

            Button("Refresh") {
                records.append(AlertsRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("alerts_refresh_button")
        }
        .padding()
    }
}
