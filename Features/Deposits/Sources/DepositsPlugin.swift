import SwiftUI
import DesignKit
import Networking
import ImageCache

/// The Deposits feature module.
public struct Deposits {
    public static let identifier = "com.example.deposits"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", ImageCacheService.identifier]

    public static func makeView() -> some View {
        DepositsView()
    }
}

/// A single Deposits record shown in the feature UI.
public struct DepositsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Deposits \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct DepositsView: View {
    @State private var records: [DepositsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Deposits")
                .font(.title)
                .accessibilityIdentifier("deposits_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("deposits_count")

            Button("Refresh") {
                records.append(DepositsRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("deposits_refresh_button")
        }
        .padding()
    }
}
