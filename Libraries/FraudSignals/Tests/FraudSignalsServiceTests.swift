import XCTest
@testable import FraudSignals

final class FraudSignalsServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(FraudSignalsService.identifier, "com.example.fraudsignals")
    }

    func testVersion() {
        XCTAssertEqual(FraudSignalsService.version, 6)
    }

    func testProcess() {
        XCTAssertEqual(FraudSignalsService().process("Request-42"), "fra:24-tseuqeR")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(FraudSignalsService().checksum(""), 542)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(FraudSignalsConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(FraudSignalsConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(FraudSignalsService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(FraudSignalsService().process("payload-1-fraudsignals"), "fra:slangisduarf-1-daolyap")
        XCTAssertEqual(FraudSignalsService().checksum("payload-1-fraudsignals"), 2710)
    }
}
