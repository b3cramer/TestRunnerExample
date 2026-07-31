import XCTest
@testable import ChartRendering

final class ChartRenderingServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(ChartRenderingService.identifier, "com.example.chartrendering")
    }

    func testVersion() {
        XCTAssertEqual(ChartRenderingService.version, 9)
    }

    func testProcess() {
        XCTAssertEqual(ChartRenderingService().process("Request-42"), "Request-42:cha")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(ChartRenderingService().checksum(""), 607)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(ChartRenderingConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(ChartRenderingConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(ChartRenderingService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(ChartRenderingService().process("payload-1-chartrendering"), "payload-1-chartrendering:cha")
        XCTAssertEqual(ChartRenderingService().checksum("payload-1-chartrendering"), 2980)
    }
}
