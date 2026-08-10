import SwiftUI
import DesignKit
import Authentication
import Alerts

/// The FraudAlerts feature module.
public struct FraudAlerts {
    public static let identifier = "com.example.fraudalerts"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AuthenticationService.identifier]

    /// Feature modules this one links against.
    public static let linkedModules: [String] = [Alerts.identifier]

    public static func makeView() -> some View {
        FraudAlertsView()
    }
}

/// A single FraudAlerts record shown in the feature UI.
public struct FraudAlertsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "FraudAlerts \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct FraudAlertsView: View {
    @State private var records: [FraudAlertsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("FraudAlerts")
                .font(.title)
                .accessibilityIdentifier("fraudalerts_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("fraudalerts_count")

            Button("Refresh") {
                records.append(FraudAlertsRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("fraudalerts_refresh_button")
        }
        .padding()
    }
}
