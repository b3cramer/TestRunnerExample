import SwiftUI
import DesignKit
import Crypto
import Experimentation

/// The Chat feature module.
public struct Chat {
    public static let identifier = "com.example.chat"

    /// Identifiers of the support libraries this feature uses.
    public static let services: [String] = [CryptoService.identifier, ExperimentationService.identifier]

    public static func makeView() -> some View {
        ChatView()
    }
}

/// A single Chat record shown in the feature UI.
public struct ChatRecord {
    public let id: String
    public let amount: Double
    public let isActive: Bool

    public init(id: String, amount: Double, isActive: Bool) {
        self.id = id
        self.amount = amount
        self.isActive = isActive
    }

    public var displayTitle: String {
        "Chat \(id)"
    }

    public func validate() -> Bool {
        !id.isEmpty && amount >= 1.0
    }

    public func fee() -> Double {
        amount * 0.02
    }
}

struct ChatView: View {
    @State private var records: [ChatRecord] = []

    var body: some View {
        VStack(spacing: DesignTokens.padding) {
            Text("Chat")
                .font(.title)
                .accessibilityIdentifier("chat_title")

            Text("\(records.count) records")
                .accessibilityIdentifier("chat_count")

            Button("Refresh") {
                records.append(ChatRecord(id: "rec-\(records.count)", amount: 2.0, isActive: true))
            }
            .buttonStyle(PrimaryButtonStyle())
            .accessibilityIdentifier("chat_refresh_button")
        }
        .padding()
    }
}
