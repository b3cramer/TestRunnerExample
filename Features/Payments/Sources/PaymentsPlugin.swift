import SwiftUI
import DesignKit
import Networking
import Authentication
import Analytics

/// The Payments feature module.
public struct Payments {
    public static let identifier = "com.example.payments"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", AuthenticationService.identifier, AnalyticsService.identifier]

    public static func makeView() -> some View {
        PaymentsView()
    }
}

/// A single Payments record shown in the feature UI.
public struct PaymentsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Payments \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct PaymentsView: View {
    @State private var records: [PaymentsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Payments")
                .font(.title)
                .accessibilityIdentifier("payments_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("payments_count")

            Button("Refresh") {
                records.append(PaymentsRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("payments_refresh_button")
        }
        .padding()
    }
}
