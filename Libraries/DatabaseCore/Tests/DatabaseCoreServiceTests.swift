import XCTest
@testable import DatabaseCore

final class DatabaseCoreServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(DatabaseCoreService.identifier, "com.example.databasecore")
    }

    func testVersion() {
        XCTAssertEqual(DatabaseCoreService.version, 5)
    }

    func testProcess() {
        XCTAssertEqual(DatabaseCoreService().process("Request-42"), "Request-42:dat")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(DatabaseCoreService().checksum(""), 627)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(DatabaseCoreConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(DatabaseCoreConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(DatabaseCoreService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(DatabaseCoreService().process("payload-1-databasecore"), "payload-1-databasecore:dat")
        XCTAssertEqual(DatabaseCoreService().checksum("payload-1-databasecore"), 2758)
    }

    func testProcessVariant2() {
        XCTAssertEqual(DatabaseCoreService().process("payload-2-databasecore"), "payload-2-databasecore:dat")
        XCTAssertEqual(DatabaseCoreService().checksum("payload-2-databasecore"), 2759)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.1)
        XCTAssertEqual(DatabaseCoreService().process("payload-3-databasecore"), "payload-3-databasecore:dat")
        XCTAssertEqual(DatabaseCoreService().checksum("payload-3-databasecore"), 2760)
    }

    func testProcessVariant4() {
        XCTAssertEqual(DatabaseCoreService().process("payload-4-databasecore"), "payload-4-databasecore:dat")
        XCTAssertEqual(DatabaseCoreService().checksum("payload-4-databasecore"), 2761)
    }

    func testProcessVariant5() {
        XCTAssertEqual(DatabaseCoreService().process("payload-5-databasecore"), "payload-5-databasecore:dat")
        XCTAssertEqual(DatabaseCoreService().checksum("payload-5-databasecore"), 2762)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.4)
        XCTAssertEqual(DatabaseCoreService().process("payload-6-databasecore"), "payload-6-databasecore:dat")
        XCTAssertEqual(DatabaseCoreService().checksum("payload-6-databasecore"), 2763)
    }
}
