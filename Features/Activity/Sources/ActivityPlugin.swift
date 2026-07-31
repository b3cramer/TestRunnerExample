import SwiftUI
import DesignKit
import Networking
import Formatting

/// The Activity feature module.
public struct Activity {
    public static let identifier = "com.example.activity"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", FormattingService.identifier]

    public static func makeView() -> some View {
        ActivityView()
    }
}

/// A single Activity record shown in the feature UI.
public struct ActivityRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Activity \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct ActivityView: View {
    @State private var records: [ActivityRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Activity")
                .font(.title)
                .accessibilityIdentifier("activity_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("activity_count")

            Button("Refresh") {
                records.append(ActivityRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("activity_refresh_button")
        }
        .padding()
    }
}
