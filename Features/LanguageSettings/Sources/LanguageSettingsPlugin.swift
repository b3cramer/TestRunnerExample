import SwiftUI
import DesignKit
import Analytics
import SyncEngine

/// The LanguageSettings feature module.
public struct LanguageSettings {
    public static let identifier = "com.example.languagesettings"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AnalyticsService.identifier, SyncEngineService.identifier]

    public static func makeView() -> some View {
        LanguageSettingsView()
    }
}

/// A single LanguageSettings record shown in the feature UI.
public struct LanguageSettingsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "LanguageSettings \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct LanguageSettingsView: View {
    @State private var records: [LanguageSettingsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("LanguageSettings")
                .font(.title)
                .accessibilityIdentifier("languagesettings_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("languagesettings_count")

            Button("Refresh") {
                records.append(LanguageSettingsRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("languagesettings_refresh_button")
        }
        .padding()
    }
}
