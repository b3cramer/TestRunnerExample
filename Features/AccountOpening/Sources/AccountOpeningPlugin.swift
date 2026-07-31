import SwiftUI
import DesignKit
import DiskCache

/// The AccountOpening feature module.
public struct AccountOpening {
    public static let identifier = "com.example.accountopening"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [DiskCacheService.identifier]

    public static func makeView() -> some View {
        AccountOpeningView()
    }
}

/// A single AccountOpening record shown in the feature UI.
public struct AccountOpeningRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "AccountOpening \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct AccountOpeningView: View {
    @State private var records: [AccountOpeningRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("AccountOpening")
                .font(.title)
                .accessibilityIdentifier("accountopening_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("accountopening_count")

            Button("Refresh") {
                records.append(AccountOpeningRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("accountopening_refresh_button")
        }
        .padding()
    }
}
