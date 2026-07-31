import SwiftUI
import DesignKit
import FeatureFlags

/// The Appointments feature module.
public struct Appointments {
    public static let identifier = "com.example.appointments"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [FeatureFlagsService.identifier]

    public static func makeView() -> some View {
        AppointmentsView()
    }
}

/// A single Appointments record shown in the feature UI.
public struct AppointmentsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Appointments \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct AppointmentsView: View {
    @State private var records: [AppointmentsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Appointments")
                .font(.title)
                .accessibilityIdentifier("appointments_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("appointments_count")

            Button("Refresh") {
                records.append(AppointmentsRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("appointments_refresh_button")
        }
        .padding()
    }
}
