import SwiftUI
import DesignKit
import BiometricAuth
import Validation

/// The Feedback feature module.
public struct Feedback {
    public static let identifier = "com.example.feedback"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [BiometricAuthService.identifier, ValidationService.identifier]

    public static func makeView() -> some View {
        FeedbackView()
    }
}

/// A single Feedback record shown in the feature UI.
public struct FeedbackRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Feedback \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct FeedbackView: View {
    @State private var records: [FeedbackRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Feedback")
                .font(.title)
                .accessibilityIdentifier("feedback_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("feedback_count")

            Button("Refresh") {
                records.append(FeedbackRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("feedback_refresh_button")
        }
        .padding()
    }
}
