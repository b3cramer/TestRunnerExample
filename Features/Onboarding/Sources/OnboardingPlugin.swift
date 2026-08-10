import SwiftUI
import DesignKit
import Authentication
import Analytics
import FeatureFlags

/// The Onboarding feature module.
public struct Onboarding {
    public static let identifier = "com.example.onboarding"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AuthenticationService.identifier, AnalyticsService.identifier, FeatureFlagsService.identifier]

    public static func makeView() -> some View {
        OnboardingView()
    }
}

/// A single Onboarding record shown in the feature UI.
public struct OnboardingRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Onboarding \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.05
    }
}

struct OnboardingView: View {
    @State private var records: [OnboardingRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Onboarding")
                .font(.title)
                .accessibilityIdentifier("onboarding_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("onboarding_count")

            Button("Refresh") {
                records.append(OnboardingRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("onboarding_refresh_button")
        }
        .padding()
    }
}
