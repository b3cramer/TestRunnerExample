import SwiftUI
import DesignKit
import Networking
import Analytics

/// The Search feature module.
public struct Search {
    public static let identifier = "com.example.search"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", AnalyticsService.identifier]

    public static func makeView() -> some View {
        SearchView()
    }
}

/// A single Search record shown in the feature UI.
public struct SearchRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Search \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct SearchView: View {
    @State private var records: [SearchRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Search")
                .font(.title)
                .accessibilityIdentifier("search_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("search_count")

            Button("Refresh") {
                records.append(SearchRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("search_refresh_button")
        }
        .padding()
    }
}
