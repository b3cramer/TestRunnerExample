import SwiftUI
import DesignKit
import PushMessaging
import Persistence

/// The Notifications feature module.
public struct Notifications {
    public static let identifier = "com.example.notifications"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [PushMessagingService.identifier, PersistenceService.identifier]

    public static func makeView() -> some View {
        NotificationsView()
    }
}

/// A single Notifications record shown in the feature UI.
public struct NotificationsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Notifications \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct NotificationsView: View {
    @State private var records: [NotificationsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Notifications")
                .font(.title)
                .accessibilityIdentifier("notifications_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("notifications_count")

            Button("Refresh") {
                records.append(NotificationsRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("notifications_refresh_button")
        }
        .padding()
    }
}
