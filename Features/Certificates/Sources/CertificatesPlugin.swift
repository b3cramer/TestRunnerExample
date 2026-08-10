import SwiftUI
import DesignKit
import AppConfig
import Crypto
import Experimentation

/// The Certificates feature module.
public struct Certificates {
    public static let identifier = "com.example.certificates"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [AppConfigService.identifier, CryptoService.identifier, ExperimentationService.identifier]

    public static func makeView() -> some View {
        CertificatesView()
    }
}

/// A single Certificates record shown in the feature UI.
public struct CertificatesRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Certificates \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 10.0
    }

    public func fee() -> Double {
        amount * 0.01
    }
}

struct CertificatesView: View {
    @State private var records: [CertificatesRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Certificates")
                .font(.title)
                .accessibilityIdentifier("certificates_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("certificates_count")

            Button("Refresh") {
                records.append(CertificatesRecord(id: "rec-\(records.count)", amount: 11.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("certificates_refresh_button")
        }
        .padding()
    }
}
