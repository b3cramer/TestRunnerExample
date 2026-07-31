import SwiftUI
import DesignKit
import Analytics
import CrashReporting
import SyncEngine

/// The SecureInbox feature module.
public struct SecureInbox {
    public static let identifier = "com.example.secureinbox"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AnalyticsService.identifier, CrashReportingService.identifier, SyncEngineService.identifier]

    public static func makeView() -> some View {
        SecureInboxView()
    }
}

/// A single SecureInbox record shown in the feature UI.
public struct SecureInboxRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "SecureInbox \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct SecureInboxView: View {
    @State private var records: [SecureInboxRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("SecureInbox")
                .font(.title)
                .accessibilityIdentifier("secureinbox_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("secureinbox_count")

            Button("Refresh") {
                records.append(SecureInboxRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("secureinbox_refresh_button")
        }
        .padding()
    }
}
