import XCTest
@testable import Analytics

final class AnalyticsServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(AnalyticsService.identifier, "com.example.analytics")
    }

    func testVersion() {
        XCTAssertEqual(AnalyticsService.version, 6)
    }

    func testProcess() {
        XCTAssertEqual(AnalyticsService().process("Request-42"), "ana:24-tseuqeR")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(AnalyticsService().checksum(""), 130)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(AnalyticsConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(AnalyticsConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(AnalyticsService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(AnalyticsService().process("payload-1-analytics"), "ana:scitylana-1-daolyap")
        XCTAssertEqual(AnalyticsService().checksum("payload-1-analytics"), 1983)
    }

    func testProcessVariant2() {
        XCTAssertEqual(AnalyticsService().process("payload-2-analytics"), "ana:scitylana-2-daolyap")
        XCTAssertEqual(AnalyticsService().checksum("payload-2-analytics"), 1984)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.4)
        XCTAssertEqual(AnalyticsService().process("payload-3-analytics"), "ana:scitylana-3-daolyap")
        XCTAssertEqual(AnalyticsService().checksum("payload-3-analytics"), 1985)
    }

    func testProcessVariant4() {
        XCTAssertEqual(AnalyticsService().process("payload-4-analytics"), "ana:scitylana-4-daolyap")
        XCTAssertEqual(AnalyticsService().checksum("payload-4-analytics"), 1986)
    }
}
