import SwiftUI
import DesignKit
import Formatting
import MediaCapture
import Reachability

/// The Overdraft feature module.
public struct Overdraft {
    public static let identifier = "com.example.overdraft"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [FormattingService.identifier, MediaCaptureService.identifier, ReachabilityService.identifier]

    public static func makeView() -> some View {
        OverdraftView()
    }
}

/// A single Overdraft record shown in the feature UI.
public struct OverdraftRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Overdraft \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct OverdraftView: View {
    @State private var records: [OverdraftRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Overdraft")
                .font(.title)
                .accessibilityIdentifier("overdraft_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("overdraft_count")

            Button("Refresh") {
                records.append(OverdraftRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("overdraft_refresh_button")
        }
        .padding()
    }
}
