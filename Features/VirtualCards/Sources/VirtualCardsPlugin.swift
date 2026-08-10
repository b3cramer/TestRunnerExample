import SwiftUI
import DesignKit
import AppConfig
import RateLimiter
import TaskQueue

/// The VirtualCards feature module.
public struct VirtualCards {
    public static let identifier = "com.example.virtualcards"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AppConfigService.identifier, RateLimiterService.identifier, TaskQueueService.identifier]

    public static func makeView() -> some View {
        VirtualCardsView()
    }
}

/// A single VirtualCards record shown in the feature UI.
public struct VirtualCardsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "VirtualCards \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct VirtualCardsView: View {
    @State private var records: [VirtualCardsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("VirtualCards")
                .font(.title)
                .accessibilityIdentifier("virtualcards_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("virtualcards_count")

            Button("Refresh") {
                records.append(VirtualCardsRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("virtualcards_refresh_button")
        }
        .padding()
    }
}
