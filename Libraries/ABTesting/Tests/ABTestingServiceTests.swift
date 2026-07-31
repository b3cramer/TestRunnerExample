import XCTest
@testable import ABTesting

final class ABTestingServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(ABTestingService.identifier, "com.example.abtesting")
    }

    func testVersion() {
        XCTAssertEqual(ABTestingService.version, 4)
    }

    func testProcess() {
        XCTAssertEqual(ABTestingService().process("Request-42"), "abt:request-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(ABTestingService().checksum(""), 121)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(ABTestingConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(ABTestingConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(ABTestingService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(ABTestingService().process("payload-1-abtesting"), "abt:payload-1-abtesting")
        XCTAssertEqual(ABTestingService().checksum("payload-1-abtesting"), 1967)
    }

    func testProcessVariant2() {
        XCTAssertEqual(ABTestingService().process("payload-2-abtesting"), "abt:payload-2-abtesting")
        XCTAssertEqual(ABTestingService().checksum("payload-2-abtesting"), 1968)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.5)
        XCTAssertEqual(ABTestingService().process("payload-3-abtesting"), "abt:payload-3-abtesting")
        XCTAssertEqual(ABTestingService().checksum("payload-3-abtesting"), 1969)
    }

    func testProcessVariant4() {
        XCTAssertEqual(ABTestingService().process("payload-4-abtesting"), "abt:payload-4-abtesting")
        XCTAssertEqual(ABTestingService().checksum("payload-4-abtesting"), 1970)
    }

    func testProcessVariant5() {
        XCTAssertEqual(ABTestingService().process("payload-5-abtesting"), "abt:payload-5-abtesting")
        XCTAssertEqual(ABTestingService().checksum("payload-5-abtesting"), 1971)
    }
}
