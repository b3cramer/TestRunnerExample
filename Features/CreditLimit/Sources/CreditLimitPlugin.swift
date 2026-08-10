import SwiftUI
import DesignKit
import Networking
import Sanitization

/// The CreditLimit feature module.
public struct CreditLimit {
    public static let identifier = "com.example.creditlimit"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", SanitizationService.identifier]

    public static func makeView() -> some View {
        CreditLimitView()
    }
}

/// A single CreditLimit record shown in the feature UI.
public struct CreditLimitRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "CreditLimit \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct CreditLimitView: View {
    @State private var records: [CreditLimitRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("CreditLimit")
                .font(.title)
                .accessibilityIdentifier("creditlimit_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("creditlimit_count")

            Button("Refresh") {
                records.append(CreditLimitRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("creditlimit_refresh_button")
        }
        .padding()
    }
}
