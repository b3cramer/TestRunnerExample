import SwiftUI
import DesignKit
import Reachability

/// The Branches feature module.
public struct Branches {
    public static let identifier = "com.example.branches"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [ReachabilityService.identifier]

    public static func makeView() -> some View {
        BranchesView()
    }
}

/// A single Branches record shown in the feature UI.
public struct BranchesRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Branches \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct BranchesView: View {
    @State private var records: [BranchesRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Branches")
                .font(.title)
                .accessibilityIdentifier("branches_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("branches_count")

            Button("Refresh") {
                records.append(BranchesRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("branches_refresh_button")
        }
        .padding()
    }
}
