import SwiftUI
import DesignKit
import Persistence
import ImageCache

/// The Profile feature module.
public struct Profile {
    public static let identifier = "com.example.profile"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [PersistenceService.identifier, ImageCacheService.identifier]

    public static func makeView() -> some View {
        ProfileView()
    }
}

/// A single Profile record shown in the feature UI.
public struct ProfileRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Profile \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct ProfileView: View {
    @State private var records: [ProfileRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Profile")
                .font(.title)
                .accessibilityIdentifier("profile_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("profile_count")

            Button("Refresh") {
                records.append(ProfileRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("profile_refresh_button")
        }
        .padding()
    }
}
