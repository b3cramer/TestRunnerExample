import XCTest
@testable import Experimentation

final class ExperimentationServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(ExperimentationService.identifier, "com.example.experimentation")
    }

    func testVersion() {
        XCTAssertEqual(ExperimentationService.version, 5)
    }

    func testProcess() {
        XCTAssertEqual(ExperimentationService().process("Request-42"), "exp:REQUEST-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(ExperimentationService().checksum(""), 844)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(ExperimentationConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(ExperimentationConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(ExperimentationService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(ExperimentationService().process("payload-1-experimentation"), "exp:PAYLOAD-1-EXPERIMENTATION")
        XCTAssertEqual(ExperimentationService().checksum("payload-1-experimentation"), 3357)
    }

    func testProcessVariant2() {
        XCTAssertEqual(ExperimentationService().process("payload-2-experimentation"), "exp:PAYLOAD-2-EXPERIMENTATION")
        XCTAssertEqual(ExperimentationService().checksum("payload-2-experimentation"), 3358)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.8)
        XCTAssertEqual(ExperimentationService().process("payload-3-experimentation"), "exp:PAYLOAD-3-EXPERIMENTATION")
        XCTAssertEqual(ExperimentationService().checksum("payload-3-experimentation"), 3359)
    }
}
