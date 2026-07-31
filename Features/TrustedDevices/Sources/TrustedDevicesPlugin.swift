import SwiftUI
import DesignKit
import PushMessaging

/// The TrustedDevices feature module.
public struct TrustedDevices {
    public static let identifier = "com.example.trusteddevices"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [PushMessagingService.identifier]

    public static func makeView() -> some View {
        TrustedDevicesView()
    }
}

/// A single TrustedDevices record shown in the feature UI.
public struct TrustedDevicesRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "TrustedDevices \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct TrustedDevicesView: View {
    @State private var records: [TrustedDevicesRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("TrustedDevices")
                .font(.title)
                .accessibilityIdentifier("trusteddevices_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("trusteddevices_count")

            Button("Refresh") {
                records.append(TrustedDevicesRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("trusteddevices_refresh_button")
        }
        .padding()
    }
}
