import SwiftUI
import DesignKit
import ABTesting
import CoreUtils
import SessionKit

/// The ATMLocator feature module.
public struct ATMLocator {
    public static let identifier = "com.example.atmlocator"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [ABTestingService.identifier, CoreUtilsService.identifier, SessionKitService.identifier]

    public static func makeView() -> some View {
        ATMLocatorView()
    }
}

/// A single ATMLocator record shown in the feature UI.
public struct ATMLocatorRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "ATMLocator \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct ATMLocatorView: View {
    @State private var records: [ATMLocatorRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("ATMLocator")
                .font(.title)
                .accessibilityIdentifier("atmlocator_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("atmlocator_count")

            Button("Refresh") {
                records.append(ATMLocatorRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("atmlocator_refresh_button")
        }
        .padding()
    }
}
