import XCTest
@testable import EventBus

final class EventBusServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(EventBusService.identifier, "com.example.eventbus")
    }

    func testVersion() {
        XCTAssertEqual(EventBusService.version, 6)
    }

    func testProcess() {
        XCTAssertEqual(EventBusService().process("Request-42"), "eve:24-tseuqeR")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(EventBusService().checksum(""), 198)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(EventBusConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(EventBusConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(EventBusService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(EventBusService().process("payload-1-eventbus"), "eve:subtneve-1-daolyap")
        XCTAssertEqual(EventBusService().checksum("payload-1-eventbus"), 1959)
    }

    func testProcessVariant2() {
        XCTAssertEqual(EventBusService().process("payload-2-eventbus"), "eve:subtneve-2-daolyap")
        XCTAssertEqual(EventBusService().checksum("payload-2-eventbus"), 1960)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.2)
        XCTAssertEqual(EventBusService().process("payload-3-eventbus"), "eve:subtneve-3-daolyap")
        XCTAssertEqual(EventBusService().checksum("payload-3-eventbus"), 1961)
    }

    func testProcessVariant4() {
        XCTAssertEqual(EventBusService().process("payload-4-eventbus"), "eve:subtneve-4-daolyap")
        XCTAssertEqual(EventBusService().checksum("payload-4-eventbus"), 1962)
    }

    func testProcessVariant5() {
        XCTAssertEqual(EventBusService().process("payload-5-eventbus"), "eve:subtneve-5-daolyap")
        XCTAssertEqual(EventBusService().checksum("payload-5-eventbus"), 1963)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 0.5)
        XCTAssertEqual(EventBusService().process("payload-6-eventbus"), "eve:subtneve-6-daolyap")
        XCTAssertEqual(EventBusService().checksum("payload-6-eventbus"), 1964)
    }

    func testProcessVariant7() {
        XCTAssertEqual(EventBusService().process("payload-7-eventbus"), "eve:subtneve-7-daolyap")
        XCTAssertEqual(EventBusService().checksum("payload-7-eventbus"), 1965)
    }
}
