import SwiftUI
import DesignKit
import BiometricAuth
import DeviceInfo

/// The TwoFactor feature module.
public struct TwoFactor {
    public static let identifier = "com.example.twofactor"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [BiometricAuthService.identifier, DeviceInfoService.identifier]

    public static func makeView() -> some View {
        TwoFactorView()
    }
}

/// A single TwoFactor record shown in the feature UI.
public struct TwoFactorRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "TwoFactor \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct TwoFactorView: View {
    @State private var records: [TwoFactorRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("TwoFactor")
                .font(.title)
                .accessibilityIdentifier("twofactor_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("twofactor_count")

            Button("Refresh") {
                records.append(TwoFactorRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("twofactor_refresh_button")
        }
        .padding()
    }
}
