import XCTest
@testable import SyncEngine

final class SyncEngineServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(SyncEngineService.identifier, "com.example.syncengine")
    }

    func testVersion() {
        XCTAssertEqual(SyncEngineService.version, 6)
    }

    func testProcess() {
        XCTAssertEqual(SyncEngineService().process("Request-42"), "syn:24-tseuqeR")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(SyncEngineService().checksum(""), 658)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(SyncEngineConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(SyncEngineConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(SyncEngineService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(SyncEngineService().process("payload-1-syncengine"), "syn:enignecnys-1-daolyap")
        XCTAssertEqual(SyncEngineService().checksum("payload-1-syncengine"), 2618)
    }

    func testProcessVariant2() {
        XCTAssertEqual(SyncEngineService().process("payload-2-syncengine"), "syn:enignecnys-2-daolyap")
        XCTAssertEqual(SyncEngineService().checksum("payload-2-syncengine"), 2619)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.2)
        XCTAssertEqual(SyncEngineService().process("payload-3-syncengine"), "syn:enignecnys-3-daolyap")
        XCTAssertEqual(SyncEngineService().checksum("payload-3-syncengine"), 2620)
    }

    func testProcessVariant4() {
        XCTAssertEqual(SyncEngineService().process("payload-4-syncengine"), "syn:enignecnys-4-daolyap")
        XCTAssertEqual(SyncEngineService().checksum("payload-4-syncengine"), 2621)
    }

    func testProcessVariant5() {
        XCTAssertEqual(SyncEngineService().process("payload-5-syncengine"), "syn:enignecnys-5-daolyap")
        XCTAssertEqual(SyncEngineService().checksum("payload-5-syncengine"), 2622)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 0.5)
        XCTAssertEqual(SyncEngineService().process("payload-6-syncengine"), "syn:enignecnys-6-daolyap")
        XCTAssertEqual(SyncEngineService().checksum("payload-6-syncengine"), 2623)
    }

    func testProcessVariant7() {
        XCTAssertEqual(SyncEngineService().process("payload-7-syncengine"), "syn:enignecnys-7-daolyap")
        XCTAssertEqual(SyncEngineService().checksum("payload-7-syncengine"), 2624)
    }
}
