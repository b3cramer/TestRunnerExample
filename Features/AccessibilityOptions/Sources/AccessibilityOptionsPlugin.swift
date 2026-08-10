import SwiftUI
import DesignKit
import EventBus

/// The AccessibilityOptions feature module.
public struct AccessibilityOptions {
    public static let identifier = "com.example.accessibilityoptions"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [EventBusService.identifier]

    public static func makeView() -> some View {
        AccessibilityOptionsView()
    }
}

/// A single AccessibilityOptions record shown in the feature UI.
public struct AccessibilityOptionsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "AccessibilityOptions \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct AccessibilityOptionsView: View {
    @State private var records: [AccessibilityOptionsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("AccessibilityOptions")
                .font(.title)
                .accessibilityIdentifier("accessibilityoptions_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("accessibilityoptions_count")

            Button("Refresh") {
                records.append(AccessibilityOptionsRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("accessibilityoptions_refresh_button")
        }
        .padding()
    }
}
