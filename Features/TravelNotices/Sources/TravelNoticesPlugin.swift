import SwiftUI
import DesignKit
import ABTesting
import CoreUtils
import SessionKit

/// The TravelNotices feature module.
public struct TravelNotices {
    public static let identifier = "com.example.travelnotices"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [ABTestingService.identifier, CoreUtilsService.identifier, SessionKitService.identifier]

    public static func makeView() -> some View {
        TravelNoticesView()
    }
}

/// A single TravelNotices record shown in the feature UI.
public struct TravelNoticesRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "TravelNotices \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct TravelNoticesView: View {
    @State private var records: [TravelNoticesRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("TravelNotices")
                .font(.title)
                .accessibilityIdentifier("travelnotices_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("travelnotices_count")

            Button("Refresh") {
                records.append(TravelNoticesRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("travelnotices_refresh_button")
        }
        .padding()
    }
}
