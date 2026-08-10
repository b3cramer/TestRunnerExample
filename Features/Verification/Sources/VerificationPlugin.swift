import SwiftUI
import DesignKit
import Authentication
import ImageCache

/// The Verification feature module.
public struct Verification {
    public static let identifier = "com.example.verification"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AuthenticationService.identifier, ImageCacheService.identifier]

    public static func makeView() -> some View {
        VerificationView()
    }
}

/// A single Verification record shown in the feature UI.
public struct VerificationRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Verification \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct VerificationView: View {
    @State private var records: [VerificationRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Verification")
                .font(.title)
                .accessibilityIdentifier("verification_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("verification_count")

            Button("Refresh") {
                records.append(VerificationRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("verification_refresh_button")
        }
        .padding()
    }
}
