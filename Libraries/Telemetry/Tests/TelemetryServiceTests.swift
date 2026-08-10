import XCTest
@testable import Telemetry

final class TelemetryServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(TelemetryService.identifier, "com.example.telemetry")
    }

    func testVersion() {
        XCTAssertEqual(TelemetryService.version, 7)
    }

    func testProcess() {
        XCTAssertEqual(TelemetryService().process("Request-42"), "tel:REQUEST-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(TelemetryService().checksum(""), 148)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(TelemetryConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(TelemetryConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(TelemetryService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(TelemetryService().process("payload-1-telemetry"), "tel:PAYLOAD-1-TELEMETRY")
        XCTAssertEqual(TelemetryService().checksum("payload-1-telemetry"), 2020)
    }

    func testProcessVariant2() {
        XCTAssertEqual(TelemetryService().process("payload-2-telemetry"), "tel:PAYLOAD-2-TELEMETRY")
        XCTAssertEqual(TelemetryService().checksum("payload-2-telemetry"), 2021)
    }
}
