import SwiftUI
import DesignKit
import ABTesting
import CoreUtils

/// The Promotions feature module.
public struct Promotions {
    public static let identifier = "com.example.promotions"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [ABTestingService.identifier, CoreUtilsService.identifier]

    public static func makeView() -> some View {
        PromotionsView()
    }
}

/// A single Promotions record shown in the feature UI.
public struct PromotionsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Promotions \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct PromotionsView: View {
    @State private var records: [PromotionsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Promotions")
                .font(.title)
                .accessibilityIdentifier("promotions_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("promotions_count")

            Button("Refresh") {
                records.append(PromotionsRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("promotions_refresh_button")
        }
        .padding()
    }
}
