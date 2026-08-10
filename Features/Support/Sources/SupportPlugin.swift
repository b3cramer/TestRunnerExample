import SwiftUI
import DesignKit
import Networking
import Localization

/// The Support feature module.
public struct Support {
    public static let identifier = "com.example.support"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", LocalizationService.identifier]

    public static func makeView() -> some View {
        SupportView()
    }
}

/// A single Support record shown in the feature UI.
public struct SupportRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Support \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct SupportView: View {
    @State private var records: [SupportRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Support")
                .font(.title)
                .accessibilityIdentifier("support_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("support_count")

            Button("Refresh") {
                records.append(SupportRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("support_refresh_button")
        }
        .padding()
    }
}
