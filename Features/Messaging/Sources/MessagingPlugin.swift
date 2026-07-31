import SwiftUI
import DesignKit
import Networking
import PushMessaging
import Localization

/// The Messaging feature module.
public struct Messaging {
    public static let identifier = "com.example.messaging"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", PushMessagingService.identifier, LocalizationService.identifier]

    public static func makeView() -> some View {
        MessagingView()
    }
}

/// A single Messaging record shown in the feature UI.
public struct MessagingRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Messaging \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct MessagingView: View {
    @State private var records: [MessagingRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Messaging")
                .font(.title)
                .accessibilityIdentifier("messaging_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("messaging_count")

            Button("Refresh") {
                records.append(MessagingRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("messaging_refresh_button")
        }
        .padding()
    }
}
