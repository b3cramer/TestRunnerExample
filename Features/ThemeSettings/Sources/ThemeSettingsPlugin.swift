import SwiftUI
import DesignKit
import AppConfig
import Crypto
import TaskQueue

/// The ThemeSettings feature module.
public struct ThemeSettings {
    public static let identifier = "com.example.themesettings"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AppConfigService.identifier, CryptoService.identifier, TaskQueueService.identifier]

    public static func makeView() -> some View {
        ThemeSettingsView()
    }
}

/// A single ThemeSettings record shown in the feature UI.
public struct ThemeSettingsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "ThemeSettings \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct ThemeSettingsView: View {
    @State private var records: [ThemeSettingsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("ThemeSettings")
                .font(.title)
                .accessibilityIdentifier("themesettings_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("themesettings_count")

            Button("Refresh") {
                records.append(ThemeSettingsRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("themesettings_refresh_button")
        }
        .padding()
    }
}
