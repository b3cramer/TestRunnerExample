import SwiftUI
import DesignKit
import PermissionsKit
import Cards

/// The CardControls feature module.
public struct CardControls {
    public static let identifier = "com.example.cardcontrols"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [PermissionsKitService.identifier]

    /// Feature modules this one links against.
    public static let linkedModules: [String] = [Cards.identifier]

    public static func makeView() -> some View {
        CardControlsView()
    }
}

/// A single CardControls record shown in the feature UI.
public struct CardControlsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "CardControls \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct CardControlsView: View {
    @State private var records: [CardControlsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("CardControls")
                .font(.title)
                .accessibilityIdentifier("cardcontrols_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("cardcontrols_count")

            Button("Refresh") {
                records.append(CardControlsRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("cardcontrols_refresh_button")
        }
        .padding()
    }
}
