import SwiftUI
import DesignKit
import AppConfig
import Crypto
import Experimentation

/// The AutoLoans feature module.
public struct AutoLoans {
    public static let identifier = "com.example.autoloans"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AppConfigService.identifier, CryptoService.identifier, ExperimentationService.identifier]

    public static func makeView() -> some View {
        AutoLoansView()
    }
}

/// A single AutoLoans record shown in the feature UI.
public struct AutoLoansRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "AutoLoans \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct AutoLoansView: View {
    @State private var records: [AutoLoansRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("AutoLoans")
                .font(.title)
                .accessibilityIdentifier("autoloans_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("autoloans_count")

            Button("Refresh") {
                records.append(AutoLoansRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("autoloans_refresh_button")
        }
        .padding()
    }
}
