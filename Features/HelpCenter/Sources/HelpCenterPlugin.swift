import SwiftUI
import DesignKit
import BiometricAuth

/// The HelpCenter feature module.
public struct HelpCenter {
    public static let identifier = "com.example.helpcenter"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [BiometricAuthService.identifier]

    public static func makeView() -> some View {
        HelpCenterView()
    }
}

/// A single HelpCenter record shown in the feature UI.
public struct HelpCenterRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "HelpCenter \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct HelpCenterView: View {
    @State private var records: [HelpCenterRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("HelpCenter")
                .font(.title)
                .accessibilityIdentifier("helpcenter_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("helpcenter_count")

            Button("Refresh") {
                records.append(HelpCenterRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("helpcenter_refresh_button")
        }
        .padding()
    }
}
