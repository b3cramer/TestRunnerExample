import XCTest
@testable import Persistence

final class PersistenceServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(PersistenceService.identifier, "com.example.persistence")
    }

    func testVersion() {
        XCTAssertEqual(PersistenceService.version, 1)
    }

    func testProcess() {
        XCTAssertEqual(PersistenceService().process("Request-42"), "per:REQUEST-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(PersistenceService().checksum(""), 916)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(PersistenceConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(PersistenceConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(PersistenceService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(PersistenceService().process("payload-1-persistence"), "per:PAYLOAD-1-PERSISTENCE")
        XCTAssertEqual(PersistenceService().checksum("payload-1-persistence"), 2990)
    }

    func testProcessVariant2() {
        XCTAssertEqual(PersistenceService().process("payload-2-persistence"), "per:PAYLOAD-2-PERSISTENCE")
        XCTAssertEqual(PersistenceService().checksum("payload-2-persistence"), 2991)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 2.0)
        XCTAssertEqual(PersistenceService().process("payload-3-persistence"), "per:PAYLOAD-3-PERSISTENCE")
        XCTAssertEqual(PersistenceService().checksum("payload-3-persistence"), 2992)
    }

    func testProcessVariant4() {
        XCTAssertEqual(PersistenceService().process("payload-4-persistence"), "per:PAYLOAD-4-PERSISTENCE")
        XCTAssertEqual(PersistenceService().checksum("payload-4-persistence"), 2993)
    }

    func testProcessVariant5() {
        XCTAssertEqual(PersistenceService().process("payload-5-persistence"), "per:PAYLOAD-5-PERSISTENCE")
        XCTAssertEqual(PersistenceService().checksum("payload-5-persistence"), 2994)
    }
}
