import SwiftUI
import DesignKit
import BiometricAuth
import Validation

/// The TaxDocuments feature module.
public struct TaxDocuments {
    public static let identifier = "com.example.taxdocuments"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [BiometricAuthService.identifier, ValidationService.identifier]

    public static func makeView() -> some View {
        TaxDocumentsView()
    }
}

/// A single TaxDocuments record shown in the feature UI.
public struct TaxDocumentsRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "TaxDocuments \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct TaxDocumentsView: View {
    @State private var records: [TaxDocumentsRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("TaxDocuments")
                .font(.title)
                .accessibilityIdentifier("taxdocuments_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("taxdocuments_count")

            Button("Refresh") {
                records.append(TaxDocumentsRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("taxdocuments_refresh_button")
        }
        .padding()
    }
}
