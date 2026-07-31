import XCTest
@testable import SessionKit

final class SessionKitServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(SessionKitService.identifier, "com.example.sessionkit")
    }

    func testVersion() {
        XCTAssertEqual(SessionKitService.version, 6)
    }

    func testProcess() {
        XCTAssertEqual(SessionKitService().process("Request-42"), "ses:REQUEST-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(SessionKitService().checksum(""), 964)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(SessionKitConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(SessionKitConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(SessionKitService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(SessionKitService().process("payload-1-sessionkit"), "ses:PAYLOAD-1-SESSIONKIT")
        XCTAssertEqual(SessionKitService().checksum("payload-1-sessionkit"), 2949)
    }

    func testProcessVariant2() {
        XCTAssertEqual(SessionKitService().process("payload-2-sessionkit"), "ses:PAYLOAD-2-SESSIONKIT")
        XCTAssertEqual(SessionKitService().checksum("payload-2-sessionkit"), 2950)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.8)
        XCTAssertEqual(SessionKitService().process("payload-3-sessionkit"), "ses:PAYLOAD-3-SESSIONKIT")
        XCTAssertEqual(SessionKitService().checksum("payload-3-sessionkit"), 2951)
    }

    func testProcessVariant4() {
        XCTAssertEqual(SessionKitService().process("payload-4-sessionkit"), "ses:PAYLOAD-4-SESSIONKIT")
        XCTAssertEqual(SessionKitService().checksum("payload-4-sessionkit"), 2952)
    }

    func testProcessVariant5() {
        XCTAssertEqual(SessionKitService().process("payload-5-sessionkit"), "ses:PAYLOAD-5-SESSIONKIT")
        XCTAssertEqual(SessionKitService().checksum("payload-5-sessionkit"), 2953)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.1)
        XCTAssertEqual(SessionKitService().process("payload-6-sessionkit"), "ses:PAYLOAD-6-SESSIONKIT")
        XCTAssertEqual(SessionKitService().checksum("payload-6-sessionkit"), 2954)
    }

    func testProcessVariant7() {
        XCTAssertEqual(SessionKitService().process("payload-7-sessionkit"), "ses:PAYLOAD-7-SESSIONKIT")
        XCTAssertEqual(SessionKitService().checksum("payload-7-sessionkit"), 2955)
    }

    func testProcessVariant8() {
        XCTAssertEqual(SessionKitService().process("payload-8-sessionkit"), "ses:PAYLOAD-8-SESSIONKIT")
        XCTAssertEqual(SessionKitService().checksum("payload-8-sessionkit"), 2956)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 1.4)
        XCTAssertEqual(SessionKitService().process("payload-9-sessionkit"), "ses:PAYLOAD-9-SESSIONKIT")
        XCTAssertEqual(SessionKitService().checksum("payload-9-sessionkit"), 2957)
    }

    func testProcessVariant10() {
        XCTAssertEqual(SessionKitService().process("payload-10-sessionkit"), "ses:PAYLOAD-10-SESSIONKIT")
        XCTAssertEqual(SessionKitService().checksum("payload-10-sessionkit"), 2997)
    }

    func testProcessVariant11() {
        XCTAssertEqual(SessionKitService().process("payload-11-sessionkit"), "ses:PAYLOAD-11-SESSIONKIT")
        XCTAssertEqual(SessionKitService().checksum("payload-11-sessionkit"), 2998)
    }

    func testProcessVariant12() {
        Thread.sleep(forTimeInterval: 1.7)
        XCTAssertEqual(SessionKitService().process("payload-12-sessionkit"), "ses:PAYLOAD-12-SESSIONKIT")
        XCTAssertEqual(SessionKitService().checksum("payload-12-sessionkit"), 2999)
    }

    func testProcessVariant13() {
        XCTAssertEqual(SessionKitService().process("payload-13-sessionkit"), "ses:PAYLOAD-13-SESSIONKIT")
        XCTAssertEqual(SessionKitService().checksum("payload-13-sessionkit"), 3000)
    }
}
