import SwiftUI
import DesignKit
import MediaCapture

/// The Preferences feature module.
public struct Preferences {
    public static let identifier = "com.example.preferences"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [MediaCaptureService.identifier]

    public static func makeView() -> some View {
        PreferencesView()
    }
}

/// A single Preferences record shown in the feature UI.
public struct PreferencesRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Preferences \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct PreferencesView: View {
    @State private var records: [PreferencesRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Preferences")
                .font(.title)
                .accessibilityIdentifier("preferences_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("preferences_count")

            Button("Refresh") {
                records.append(PreferencesRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("preferences_refresh_button")
        }
        .padding()
    }
}
