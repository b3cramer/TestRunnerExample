import SwiftUI
import DesignKit
import Networking
import Localization
import Cards

/// The Disputes feature module.
public struct Disputes {
    public static let identifier = "com.example.disputes"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", LocalizationService.identifier]

    /// Feature modules this one links against.
    public static let linkedModules: [String] = [Cards.identifier]

    public static func makeView() -> some View {
        DisputesView()
    }
}

/// A single Disputes record shown in the feature UI.
public struct DisputesRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Disputes \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct DisputesView: View {
    @State private var records: [DisputesRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Disputes")
                .font(.title)
                .accessibilityIdentifier("disputes_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("disputes_count")

            Button("Refresh") {
                records.append(DisputesRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("disputes_refresh_button")
        }
        .padding()
    }
}
