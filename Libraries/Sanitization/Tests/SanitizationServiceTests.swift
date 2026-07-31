import XCTest
@testable import Sanitization

final class SanitizationServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(SanitizationService.identifier, "com.example.sanitization")
    }

    func testVersion() {
        XCTAssertEqual(SanitizationService.version, 2)
    }

    func testProcess() {
        XCTAssertEqual(SanitizationService().process("Request-42"), "Request-42:san")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(SanitizationService().checksum(""), 207)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(SanitizationConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(SanitizationConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(SanitizationService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(SanitizationService().process("payload-1-sanitization"), "payload-1-sanitization:san")
        XCTAssertEqual(SanitizationService().checksum("payload-1-sanitization"), 2401)
    }

    func testProcessVariant2() {
        XCTAssertEqual(SanitizationService().process("payload-2-sanitization"), "payload-2-sanitization:san")
        XCTAssertEqual(SanitizationService().checksum("payload-2-sanitization"), 2402)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.1)
        XCTAssertEqual(SanitizationService().process("payload-3-sanitization"), "payload-3-sanitization:san")
        XCTAssertEqual(SanitizationService().checksum("payload-3-sanitization"), 2403)
    }

    func testProcessVariant4() {
        XCTAssertEqual(SanitizationService().process("payload-4-sanitization"), "payload-4-sanitization:san")
        XCTAssertEqual(SanitizationService().checksum("payload-4-sanitization"), 2404)
    }

    func testProcessVariant5() {
        XCTAssertEqual(SanitizationService().process("payload-5-sanitization"), "payload-5-sanitization:san")
        XCTAssertEqual(SanitizationService().checksum("payload-5-sanitization"), 2405)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.4)
        XCTAssertEqual(SanitizationService().process("payload-6-sanitization"), "payload-6-sanitization:san")
        XCTAssertEqual(SanitizationService().checksum("payload-6-sanitization"), 2406)
    }
}
