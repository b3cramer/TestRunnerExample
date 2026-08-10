import SwiftUI
import DesignKit
import Networking
import PermissionsKit
import Sanitization

/// The PasswordReset feature module.
public struct PasswordReset {
    public static let identifier = "com.example.passwordreset"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = ["com.example.networking", PermissionsKitService.identifier, SanitizationService.identifier]

    public static func makeView() -> some View {
        PasswordResetView()
    }
}

/// A single PasswordReset record shown in the feature UI.
public struct PasswordResetRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "PasswordReset \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct PasswordResetView: View {
    @State private var records: [PasswordResetRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("PasswordReset")
                .font(.title)
                .accessibilityIdentifier("passwordreset_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("passwordreset_count")

            Button("Refresh") {
                records.append(PasswordResetRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("passwordreset_refresh_button")
        }
        .padding()
    }
}
