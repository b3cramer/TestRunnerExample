import SwiftUI
import DesignKit
import FraudSignals

/// The PaperlessSettings feature module.
public struct PaperlessSettings {
    public static let identifier = "com.example.paperlesssettings"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [FraudSignalsService.identifier]

    public static func makeView() -> some View {
        PaperlessSettingsView()
    }
}

/// A single PaperlessSettings record shown in the feature UI.
public struct PaperlessSettingsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "PaperlessSettings \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct PaperlessSettingsView: View {
    @State private var records: [PaperlessSettingsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("PaperlessSettings")
                .font(.title)
                .accessibilityIdentifier("paperlesssettings_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("paperlesssettings_count")

            Button("Refresh") {
                records.append(PaperlessSettingsRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("paperlesssettings_refresh_button")
        }
        .padding()
    }
}
