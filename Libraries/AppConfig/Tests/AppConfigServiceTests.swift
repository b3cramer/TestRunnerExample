import XCTest
@testable import AppConfig

final class AppConfigServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(AppConfigService.identifier, "com.example.appconfig")
    }

    func testVersion() {
        XCTAssertEqual(AppConfigService.version, 8)
    }

    func testProcess() {
        XCTAssertEqual(AppConfigService().process("Request-42"), "app:REQUEST-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(AppConfigService().checksum(""), 188)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(AppConfigConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(AppConfigConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(AppConfigService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(AppConfigService().process("payload-1-appconfig"), "app:PAYLOAD-1-APPCONFIG")
        XCTAssertEqual(AppConfigService().checksum("payload-1-appconfig"), 2024)
    }

    func testProcessVariant2() {
        XCTAssertEqual(AppConfigService().process("payload-2-appconfig"), "app:PAYLOAD-2-APPCONFIG")
        XCTAssertEqual(AppConfigService().checksum("payload-2-appconfig"), 2025)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.2)
        XCTAssertEqual(AppConfigService().process("payload-3-appconfig"), "app:PAYLOAD-3-APPCONFIG")
        XCTAssertEqual(AppConfigService().checksum("payload-3-appconfig"), 2026)
    }

    func testProcessVariant4() {
        XCTAssertEqual(AppConfigService().process("payload-4-appconfig"), "app:PAYLOAD-4-APPCONFIG")
        XCTAssertEqual(AppConfigService().checksum("payload-4-appconfig"), 2027)
    }

    func testProcessVariant5() {
        XCTAssertEqual(AppConfigService().process("payload-5-appconfig"), "app:PAYLOAD-5-APPCONFIG")
        XCTAssertEqual(AppConfigService().checksum("payload-5-appconfig"), 2028)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.5)
        XCTAssertEqual(AppConfigService().process("payload-6-appconfig"), "app:PAYLOAD-6-APPCONFIG")
        XCTAssertEqual(AppConfigService().checksum("payload-6-appconfig"), 2029)
    }

    func testProcessVariant7() {
        XCTAssertEqual(AppConfigService().process("payload-7-appconfig"), "app:PAYLOAD-7-APPCONFIG")
        XCTAssertEqual(AppConfigService().checksum("payload-7-appconfig"), 2030)
    }

    func testProcessVariant8() {
        XCTAssertEqual(AppConfigService().process("payload-8-appconfig"), "app:PAYLOAD-8-APPCONFIG")
        XCTAssertEqual(AppConfigService().checksum("payload-8-appconfig"), 2031)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 1.8)
        XCTAssertEqual(AppConfigService().process("payload-9-appconfig"), "app:PAYLOAD-9-APPCONFIG")
        XCTAssertEqual(AppConfigService().checksum("payload-9-appconfig"), 2032)
    }

    func testProcessVariant10() {
        XCTAssertEqual(AppConfigService().process("payload-10-appconfig"), "app:PAYLOAD-10-APPCONFIG")
        XCTAssertEqual(AppConfigService().checksum("payload-10-appconfig"), 2072)
    }

    func testProcessVariant11() {
        XCTAssertEqual(AppConfigService().process("payload-11-appconfig"), "app:PAYLOAD-11-APPCONFIG")
        XCTAssertEqual(AppConfigService().checksum("payload-11-appconfig"), 2073)
    }

    func testProcessVariant12() {
        Thread.sleep(forTimeInterval: 0.1)
        XCTAssertEqual(AppConfigService().process("payload-12-appconfig"), "app:PAYLOAD-12-APPCONFIG")
        XCTAssertEqual(AppConfigService().checksum("payload-12-appconfig"), 2074)
    }
}
