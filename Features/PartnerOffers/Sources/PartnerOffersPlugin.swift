import SwiftUI
import DesignKit
import PDFRendering

/// The PartnerOffers feature module.
public struct PartnerOffers {
    public static let identifier = "com.example.partneroffers"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [PDFRenderingService.identifier]

    public static func makeView() -> some View {
        PartnerOffersView()
    }
}

/// A single PartnerOffers record shown in the feature UI.
public struct PartnerOffersRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "PartnerOffers \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 100.0
    }

    public func fee() -> Double {
        amount * 0.03
    }
}

struct PartnerOffersView: View {
    @State private var records: [PartnerOffersRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("PartnerOffers")
                .font(.title)
                .accessibilityIdentifier("partneroffers_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("partneroffers_count")

            Button("Refresh") {
                records.append(PartnerOffersRecord(id: "rec-\(records.count)", amount: 101.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("partneroffers_refresh_button")
        }
        .padding()
    }
}
