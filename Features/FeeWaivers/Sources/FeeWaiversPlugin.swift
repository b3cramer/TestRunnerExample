import SwiftUI
import DesignKit
import Authentication
import RemoteConfig
import TokenStore

/// The FeeWaivers feature module.
public struct FeeWaivers {
    public static let identifier = "com.example.feewaivers"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AuthenticationService.identifier, RemoteConfigService.identifier, TokenStoreService.identifier]

    public static func makeView() -> some View {
        FeeWaiversView()
    }
}

/// A single FeeWaivers record shown in the feature UI.
public struct FeeWaiversRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "FeeWaivers \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct FeeWaiversView: View {
    @State private var records: [FeeWaiversRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("FeeWaivers")
                .font(.title)
                .accessibilityIdentifier("feewaivers_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("feewaivers_count")

            Button("Refresh") {
                records.append(FeeWaiversRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("feewaivers_refresh_button")
        }
        .padding()
    }
}
