import SwiftUI
import DesignKit
import AuditLog
import Telemetry

/// The LoginHistory feature module.
public struct LoginHistory {
    public static let identifier = "com.example.loginhistory"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AuditLogService.identifier, TelemetryService.identifier]

    public static func makeView() -> some View {
        LoginHistoryView()
    }
}

/// A single LoginHistory record shown in the feature UI.
public struct LoginHistoryRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "LoginHistory \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 0.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct LoginHistoryView: View {
    @State private var records: [LoginHistoryRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("LoginHistory")
                .font(.title)
                .accessibilityIdentifier("loginhistory_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("loginhistory_count")

            Button("Refresh") {
                records.append(LoginHistoryRecord(id: "rec-\(records.count)", amount: 1.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("loginhistory_refresh_button")
        }
        .padding()
    }
}
