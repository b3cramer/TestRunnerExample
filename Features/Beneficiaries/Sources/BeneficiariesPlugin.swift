import SwiftUI
import DesignKit
import Persistence
import Accounts

/// The Beneficiaries feature module.
public struct Beneficiaries {
    public static let identifier = "com.example.beneficiaries"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [PersistenceService.identifier]

    /// Feature modules this one links against.
    public static let linkedModules: [String] = [Accounts.identifier]

    public static func makeView() -> some View {
        BeneficiariesView()
    }
}

/// A single Beneficiaries record shown in the feature UI.
public struct BeneficiariesRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Beneficiaries \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct BeneficiariesView: View {
    @State private var records: [BeneficiariesRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Beneficiaries")
                .font(.title)
                .accessibilityIdentifier("beneficiaries_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("beneficiaries_count")

            Button("Refresh") {
                records.append(BeneficiariesRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("beneficiaries_refresh_button")
        }
        .padding()
    }
}
