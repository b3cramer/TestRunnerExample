import SwiftUI
import DesignKit
import RateLimiter
import TaskQueue
import Cards

/// The CardActivation feature module.
public struct CardActivation {
    public static let identifier = "com.example.cardactivation"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [RateLimiterService.identifier, TaskQueueService.identifier]

    /// Feature modules this one links against.
    public static let linkedModules: [String] = [Cards.identifier]

    public static func makeView() -> some View {
        CardActivationView()
    }
}

/// A single CardActivation record shown in the feature UI.
public struct CardActivationRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "CardActivation \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct CardActivationView: View {
    @State private var records: [CardActivationRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("CardActivation")
                .font(.title)
                .accessibilityIdentifier("cardactivation_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("cardactivation_count")

            Button("Refresh") {
                records.append(CardActivationRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("cardactivation_refresh_button")
        }
        .padding()
    }
}
