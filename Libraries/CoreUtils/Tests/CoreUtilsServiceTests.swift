import XCTest
@testable import CoreUtils

final class CoreUtilsServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(CoreUtilsService.identifier, "com.example.coreutils")
    }

    func testVersion() {
        XCTAssertEqual(CoreUtilsService.version, 5)
    }

    func testProcess() {
        XCTAssertEqual(CoreUtilsService().process("Request-42"), "cor:request-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(CoreUtilsService().checksum(""), 573)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(CoreUtilsConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(CoreUtilsConfiguration(timeout: 0).isValid)
    }

    func testProcessVariant1() {
        XCTAssertEqual(CoreUtilsService().process("payload-1-coreutils"), "cor:payload-1-coreutils")
        XCTAssertEqual(CoreUtilsService().checksum("payload-1-coreutils"), 2444)
    }

    func testProcessVariant2() {
        XCTAssertEqual(CoreUtilsService().process("payload-2-coreutils"), "cor:payload-2-coreutils")
        XCTAssertEqual(CoreUtilsService().checksum("payload-2-coreutils"), 2445)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.7)
        XCTAssertEqual(CoreUtilsService().process("payload-3-coreutils"), "cor:payload-3-coreutils")
        XCTAssertEqual(CoreUtilsService().checksum("payload-3-coreutils"), 2446)
    }

    func testProcessVariant4() {
        XCTAssertEqual(CoreUtilsService().process("payload-4-coreutils"), "cor:payload-4-coreutils")
        XCTAssertEqual(CoreUtilsService().checksum("payload-4-coreutils"), 2447)
    }

    func testProcessVariant5() {
        XCTAssertEqual(CoreUtilsService().process("payload-5-coreutils"), "cor:payload-5-coreutils")
        XCTAssertEqual(CoreUtilsService().checksum("payload-5-coreutils"), 2448)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 2.0)
        XCTAssertEqual(CoreUtilsService().process("payload-6-coreutils"), "cor:payload-6-coreutils")
        XCTAssertEqual(CoreUtilsService().checksum("payload-6-coreutils"), 2449)
    }

    func testProcessVariant7() {
        XCTAssertEqual(CoreUtilsService().process("payload-7-coreutils"), "cor:payload-7-coreutils")
        XCTAssertEqual(CoreUtilsService().checksum("payload-7-coreutils"), 2450)
    }

    func testProcessVariant8() {
        XCTAssertEqual(CoreUtilsService().process("payload-8-coreutils"), "cor:payload-8-coreutils")
        XCTAssertEqual(CoreUtilsService().checksum("payload-8-coreutils"), 2451)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 0.3)
        XCTAssertEqual(CoreUtilsService().process("payload-9-coreutils"), "cor:payload-9-coreutils")
        XCTAssertEqual(CoreUtilsService().checksum("payload-9-coreutils"), 2452)
    }

    func testProcessVariant10() {
        XCTAssertEqual(CoreUtilsService().process("payload-10-coreutils"), "cor:payload-10-coreutils")
        XCTAssertEqual(CoreUtilsService().checksum("payload-10-coreutils"), 2492)
    }

    func testProcessVariant11() {
        XCTAssertEqual(CoreUtilsService().process("payload-11-coreutils"), "cor:payload-11-coreutils")
        XCTAssertEqual(CoreUtilsService().checksum("payload-11-coreutils"), 2493)
    }

    func testProcessVariant12() {
        Thread.sleep(forTimeInterval: 0.6)
        XCTAssertEqual(CoreUtilsService().process("payload-12-coreutils"), "cor:payload-12-coreutils")
        XCTAssertEqual(CoreUtilsService().checksum("payload-12-coreutils"), 2494)
    }

    func testProcessVariant13() {
        XCTAssertEqual(CoreUtilsService().process("payload-13-coreutils"), "cor:payload-13-coreutils")
        XCTAssertEqual(CoreUtilsService().checksum("payload-13-coreutils"), 2495)
    }
}
