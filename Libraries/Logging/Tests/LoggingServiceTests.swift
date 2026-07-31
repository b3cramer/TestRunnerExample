import XCTest
@testable import Logging

final class LoggingServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(LoggingService.identifier, "com.example.logging")
    }

    func testVersion() {
        XCTAssertEqual(LoggingService.version, 6)
    }

    func testProcess() {
        XCTAssertEqual(LoggingService().process("Request-42"), "log:REQUEST-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(LoggingService().checksum(""), 92)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(LoggingConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(LoggingConfiguration(timeout: 0).isValid)
    }

    func testProcessVariant1() {
        XCTAssertEqual(LoggingService().process("payload-1-logging"), "log:PAYLOAD-1-LOGGING")
        XCTAssertEqual(LoggingService().checksum("payload-1-logging"), 1720)
    }

    func testProcessVariant2() {
        XCTAssertEqual(LoggingService().process("payload-2-logging"), "log:PAYLOAD-2-LOGGING")
        XCTAssertEqual(LoggingService().checksum("payload-2-logging"), 1721)
    }
}
