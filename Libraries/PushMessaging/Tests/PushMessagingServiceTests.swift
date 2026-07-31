import XCTest
@testable import PushMessaging

final class PushMessagingServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(PushMessagingService.identifier, "com.example.pushmessaging")
    }

    func testVersion() {
        XCTAssertEqual(PushMessagingService.version, 7)
    }

    func testProcess() {
        XCTAssertEqual(PushMessagingService().process("Request-42"), "Request-42:pus")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(PushMessagingService().checksum(""), 915)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(PushMessagingConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(PushMessagingConfiguration(timeout: 0).isValid)
    }
}
