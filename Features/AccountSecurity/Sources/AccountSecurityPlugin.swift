import SwiftUI
import DesignKit
import Authentication
import Crypto
import Logging

/// The AccountSecurity feature module.
public struct AccountSecurity {
    public static let identifier = "com.example.accountsecurity"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AuthenticationService.identifier, CryptoService.identifier, LoggingService.identifier]

    public static func makeView() -> some View {
        AccountSecurityView()
    }
}

/// A single AccountSecurity record shown in the feature UI.
public struct AccountSecurityRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "AccountSecurity \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.04
    }
}

struct AccountSecurityView: View {
    @State private var records: [AccountSecurityRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("AccountSecurity")
                .font(.title)
                .accessibilityIdentifier("accountsecurity_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("accountsecurity_count")

            Button("Refresh") {
                records.append(AccountSecurityRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("accountsecurity_refresh_button")
        }
        .padding()
    }
}
