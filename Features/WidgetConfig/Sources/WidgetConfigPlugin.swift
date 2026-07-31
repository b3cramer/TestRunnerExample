import SwiftUI
import DesignKit
import Crypto
import Experimentation
import KeychainStore

/// The WidgetConfig feature module.
public struct WidgetConfig {
    public static let identifier = "com.example.widgetconfig"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [CryptoService.identifier, ExperimentationService.identifier, KeychainStoreService.identifier]

    public static func makeView() -> some View {
        WidgetConfigView()
    }
}

/// A single WidgetConfig record shown in the feature UI.
public struct WidgetConfigRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "WidgetConfig \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct WidgetConfigView: View {
    @State private var records: [WidgetConfigRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("WidgetConfig")
                .font(.title)
                .accessibilityIdentifier("widgetconfig_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("widgetconfig_count")

            Button("Refresh") {
                records.append(WidgetConfigRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("widgetconfig_refresh_button")
        }
        .padding()
    }
}
