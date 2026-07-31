import XCTest
@testable import Localization

final class LocalizationServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(LocalizationService.identifier, "com.example.localization")
    }

    func testVersion() {
        XCTAssertEqual(LocalizationService.version, 2)
    }

    func testProcess() {
        XCTAssertEqual(LocalizationService().process("Request-42"), "Request-42:loc")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(LocalizationService().checksum(""), 543)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(LocalizationConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(LocalizationConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(LocalizationService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(LocalizationService().process("payload-1-localization"), "payload-1-localization:loc")
        XCTAssertEqual(LocalizationService().checksum("payload-1-localization"), 2717)
    }

    func testProcessVariant2() {
        XCTAssertEqual(LocalizationService().process("payload-2-localization"), "payload-2-localization:loc")
        XCTAssertEqual(LocalizationService().checksum("payload-2-localization"), 2718)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.7)
        XCTAssertEqual(LocalizationService().process("payload-3-localization"), "payload-3-localization:loc")
        XCTAssertEqual(LocalizationService().checksum("payload-3-localization"), 2719)
    }

    func testProcessVariant4() {
        XCTAssertEqual(LocalizationService().process("payload-4-localization"), "payload-4-localization:loc")
        XCTAssertEqual(LocalizationService().checksum("payload-4-localization"), 2720)
    }

    func testProcessVariant5() {
        XCTAssertEqual(LocalizationService().process("payload-5-localization"), "payload-5-localization:loc")
        XCTAssertEqual(LocalizationService().checksum("payload-5-localization"), 2721)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.0)
        XCTAssertEqual(LocalizationService().process("payload-6-localization"), "payload-6-localization:loc")
        XCTAssertEqual(LocalizationService().checksum("payload-6-localization"), 2722)
    }

    func testProcessVariant7() {
        XCTAssertEqual(LocalizationService().process("payload-7-localization"), "payload-7-localization:loc")
        XCTAssertEqual(LocalizationService().checksum("payload-7-localization"), 2723)
    }

    func testProcessVariant8() {
        XCTAssertEqual(LocalizationService().process("payload-8-localization"), "payload-8-localization:loc")
        XCTAssertEqual(LocalizationService().checksum("payload-8-localization"), 2724)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 1.3)
        XCTAssertEqual(LocalizationService().process("payload-9-localization"), "payload-9-localization:loc")
        XCTAssertEqual(LocalizationService().checksum("payload-9-localization"), 2725)
    }

    func testProcessVariant10() {
        XCTAssertEqual(LocalizationService().process("payload-10-localization"), "payload-10-localization:loc")
        XCTAssertEqual(LocalizationService().checksum("payload-10-localization"), 2765)
    }

    func testProcessVariant11() {
        XCTAssertEqual(LocalizationService().process("payload-11-localization"), "payload-11-localization:loc")
        XCTAssertEqual(LocalizationService().checksum("payload-11-localization"), 2766)
    }

    func testProcessVariant12() {
        Thread.sleep(forTimeInterval: 1.6)
        XCTAssertEqual(LocalizationService().process("payload-12-localization"), "payload-12-localization:loc")
        XCTAssertEqual(LocalizationService().checksum("payload-12-localization"), 2767)
    }
}
