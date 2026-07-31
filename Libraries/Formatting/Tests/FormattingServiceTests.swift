import XCTest
@testable import Formatting

final class FormattingServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(FormattingService.identifier, "com.example.formatting")
    }

    func testVersion() {
        XCTAssertEqual(FormattingService.version, 9)
    }

    func testProcess() {
        XCTAssertEqual(FormattingService().process("Request-42"), "Request-42:for")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(FormattingService().checksum(""), 551)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(FormattingConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(FormattingConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(FormattingService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(FormattingService().process("payload-1-formatting"), "payload-1-formatting:for")
        XCTAssertEqual(FormattingService().checksum("payload-1-formatting"), 2519)
    }

    func testProcessVariant2() {
        XCTAssertEqual(FormattingService().process("payload-2-formatting"), "payload-2-formatting:for")
        XCTAssertEqual(FormattingService().checksum("payload-2-formatting"), 2520)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.5)
        XCTAssertEqual(FormattingService().process("payload-3-formatting"), "payload-3-formatting:for")
        XCTAssertEqual(FormattingService().checksum("payload-3-formatting"), 2521)
    }

    func testProcessVariant4() {
        XCTAssertEqual(FormattingService().process("payload-4-formatting"), "payload-4-formatting:for")
        XCTAssertEqual(FormattingService().checksum("payload-4-formatting"), 2522)
    }

    func testProcessVariant5() {
        XCTAssertEqual(FormattingService().process("payload-5-formatting"), "payload-5-formatting:for")
        XCTAssertEqual(FormattingService().checksum("payload-5-formatting"), 2523)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.8)
        XCTAssertEqual(FormattingService().process("payload-6-formatting"), "payload-6-formatting:for")
        XCTAssertEqual(FormattingService().checksum("payload-6-formatting"), 2524)
    }

    func testProcessVariant7() {
        XCTAssertEqual(FormattingService().process("payload-7-formatting"), "payload-7-formatting:for")
        XCTAssertEqual(FormattingService().checksum("payload-7-formatting"), 2525)
    }

    func testProcessVariant8() {
        XCTAssertEqual(FormattingService().process("payload-8-formatting"), "payload-8-formatting:for")
        XCTAssertEqual(FormattingService().checksum("payload-8-formatting"), 2526)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 0.1)
        XCTAssertEqual(FormattingService().process("payload-9-formatting"), "payload-9-formatting:for")
        XCTAssertEqual(FormattingService().checksum("payload-9-formatting"), 2527)
    }

    func testProcessVariant10() {
        XCTAssertEqual(FormattingService().process("payload-10-formatting"), "payload-10-formatting:for")
        XCTAssertEqual(FormattingService().checksum("payload-10-formatting"), 2567)
    }
}
