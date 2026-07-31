import SwiftUI
import DesignKit
import Authentication

/// The Tutorials feature module.
public struct Tutorials {
    public static let identifier = "com.example.tutorials"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AuthenticationService.identifier]

    public static func makeView() -> some View {
        TutorialsView()
    }
}

/// A single Tutorials record shown in the feature UI.
public struct TutorialsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Tutorials \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct TutorialsView: View {
    @State private var records: [TutorialsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Tutorials")
                .font(.title)
                .accessibilityIdentifier("tutorials_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("tutorials_count")

            Button("Refresh") {
                records.append(TutorialsRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("tutorials_refresh_button")
        }
        .padding()
    }
}
