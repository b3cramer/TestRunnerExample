import SwiftUI
import DesignKit
import ChartRendering
import DiskCache

/// The IdentityCheck feature module.
public struct IdentityCheck {
    public static let identifier = "com.example.identitycheck"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [ChartRenderingService.identifier, DiskCacheService.identifier]

    public static func makeView() -> some View {
        IdentityCheckView()
    }
}

/// A single IdentityCheck record shown in the feature UI.
public struct IdentityCheckRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "IdentityCheck \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct IdentityCheckView: View {
    @State private var records: [IdentityCheckRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("IdentityCheck")
                .font(.title)
                .accessibilityIdentifier("identitycheck_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("identitycheck_count")

            Button("Refresh") {
                records.append(IdentityCheckRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("identitycheck_refresh_button")
        }
        .padding()
    }
}
