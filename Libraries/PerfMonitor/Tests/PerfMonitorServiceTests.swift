import XCTest
@testable import PerfMonitor

final class PerfMonitorServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(PerfMonitorService.identifier, "com.example.perfmonitor")
    }

    func testVersion() {
        XCTAssertEqual(PerfMonitorService.version, 9)
    }

    func testProcess() {
        XCTAssertEqual(PerfMonitorService().process("Request-42"), "Request-42:per")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(PerfMonitorService().checksum(""), 919)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(PerfMonitorConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(PerfMonitorConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(PerfMonitorService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(PerfMonitorService().process("payload-1-perfmonitor"), "payload-1-perfmonitor:per")
        XCTAssertEqual(PerfMonitorService().checksum("payload-1-perfmonitor"), 3009)
    }

    func testProcessVariant2() {
        XCTAssertEqual(PerfMonitorService().process("payload-2-perfmonitor"), "payload-2-perfmonitor:per")
        XCTAssertEqual(PerfMonitorService().checksum("payload-2-perfmonitor"), 3010)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.3)
        XCTAssertEqual(PerfMonitorService().process("payload-3-perfmonitor"), "payload-3-perfmonitor:per")
        XCTAssertEqual(PerfMonitorService().checksum("payload-3-perfmonitor"), 3011)
    }

    func testProcessVariant4() {
        XCTAssertEqual(PerfMonitorService().process("payload-4-perfmonitor"), "payload-4-perfmonitor:per")
        XCTAssertEqual(PerfMonitorService().checksum("payload-4-perfmonitor"), 3012)
    }

    func testProcessVariant5() {
        XCTAssertEqual(PerfMonitorService().process("payload-5-perfmonitor"), "payload-5-perfmonitor:per")
        XCTAssertEqual(PerfMonitorService().checksum("payload-5-perfmonitor"), 3013)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 0.6)
        XCTAssertEqual(PerfMonitorService().process("payload-6-perfmonitor"), "payload-6-perfmonitor:per")
        XCTAssertEqual(PerfMonitorService().checksum("payload-6-perfmonitor"), 3014)
    }

    func testProcessVariant7() {
        XCTAssertEqual(PerfMonitorService().process("payload-7-perfmonitor"), "payload-7-perfmonitor:per")
        XCTAssertEqual(PerfMonitorService().checksum("payload-7-perfmonitor"), 3015)
    }

    func testProcessVariant8() {
        XCTAssertEqual(PerfMonitorService().process("payload-8-perfmonitor"), "payload-8-perfmonitor:per")
        XCTAssertEqual(PerfMonitorService().checksum("payload-8-perfmonitor"), 3016)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 0.9)
        XCTAssertEqual(PerfMonitorService().process("payload-9-perfmonitor"), "payload-9-perfmonitor:per")
        XCTAssertEqual(PerfMonitorService().checksum("payload-9-perfmonitor"), 3017)
    }

    func testProcessVariant10() {
        XCTAssertEqual(PerfMonitorService().process("payload-10-perfmonitor"), "payload-10-perfmonitor:per")
        XCTAssertEqual(PerfMonitorService().checksum("payload-10-perfmonitor"), 3057)
    }

    func testProcessVariant11() {
        XCTAssertEqual(PerfMonitorService().process("payload-11-perfmonitor"), "payload-11-perfmonitor:per")
        XCTAssertEqual(PerfMonitorService().checksum("payload-11-perfmonitor"), 3058)
    }

    func testProcessVariant12() {
        Thread.sleep(forTimeInterval: 1.2)
        XCTAssertEqual(PerfMonitorService().process("payload-12-perfmonitor"), "payload-12-perfmonitor:per")
        XCTAssertEqual(PerfMonitorService().checksum("payload-12-perfmonitor"), 3059)
    }

    func testProcessVariant13() {
        XCTAssertEqual(PerfMonitorService().process("payload-13-perfmonitor"), "payload-13-perfmonitor:per")
        XCTAssertEqual(PerfMonitorService().checksum("payload-13-perfmonitor"), 3060)
    }
}
