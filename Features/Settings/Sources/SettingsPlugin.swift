import SwiftUI
import DesignKit
import FeatureFlags
import Localization
import Persistence

/// The Settings feature module.
public struct Settings {
    public static let identifier = "com.example.settings"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [FeatureFlagsService.identifier, LocalizationService.identifier, PersistenceService.identifier]

    public static func makeView() -> some View {
        SettingsView()
    }
}

/// A single Settings record shown in the feature UI.
public struct SettingsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Settings \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct SettingsView: View {
    @State private var records: [SettingsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Settings")
                .font(.title)
                .accessibilityIdentifier("settings_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("settings_count")

            Button("Refresh") {
                records.append(SettingsRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("settings_refresh_button")
        }
        .padding()
    }
}
