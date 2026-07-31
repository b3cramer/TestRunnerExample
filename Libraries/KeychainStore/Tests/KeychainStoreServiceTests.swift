import XCTest
@testable import KeychainStore

final class KeychainStoreServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(KeychainStoreService.identifier, "com.example.keychainstore")
    }

    func testVersion() {
        XCTAssertEqual(KeychainStoreService.version, 5)
    }

    func testProcess() {
        XCTAssertEqual(KeychainStoreService().process("Request-42"), "key:request-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(KeychainStoreService().checksum(""), 921)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(KeychainStoreConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(KeychainStoreConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(KeychainStoreService.upstream.count, 1)
    }
}
