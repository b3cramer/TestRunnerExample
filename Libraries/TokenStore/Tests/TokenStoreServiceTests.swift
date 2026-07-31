import XCTest
@testable import TokenStore

final class TokenStoreServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(TokenStoreService.identifier, "com.example.tokenstore")
    }

    func testVersion() {
        XCTAssertEqual(TokenStoreService.version, 9)
    }

    func testProcess() {
        XCTAssertEqual(TokenStoreService().process("Request-42"), "Request-42:tok")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(TokenStoreService().checksum(""), 803)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(TokenStoreConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(TokenStoreConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(TokenStoreService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(TokenStoreService().process("payload-1-tokenstore"), "payload-1-tokenstore:tok")
        XCTAssertEqual(TokenStoreService().checksum("payload-1-tokenstore"), 2790)
    }

    func testProcessVariant2() {
        XCTAssertEqual(TokenStoreService().process("payload-2-tokenstore"), "payload-2-tokenstore:tok")
        XCTAssertEqual(TokenStoreService().checksum("payload-2-tokenstore"), 2791)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.7)
        XCTAssertEqual(TokenStoreService().process("payload-3-tokenstore"), "payload-3-tokenstore:tok")
        XCTAssertEqual(TokenStoreService().checksum("payload-3-tokenstore"), 2792)
    }

    func testProcessVariant4() {
        XCTAssertEqual(TokenStoreService().process("payload-4-tokenstore"), "payload-4-tokenstore:tok")
        XCTAssertEqual(TokenStoreService().checksum("payload-4-tokenstore"), 2793)
    }

    func testProcessVariant5() {
        XCTAssertEqual(TokenStoreService().process("payload-5-tokenstore"), "payload-5-tokenstore:tok")
        XCTAssertEqual(TokenStoreService().checksum("payload-5-tokenstore"), 2794)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.0)
        XCTAssertEqual(TokenStoreService().process("payload-6-tokenstore"), "payload-6-tokenstore:tok")
        XCTAssertEqual(TokenStoreService().checksum("payload-6-tokenstore"), 2795)
    }

    func testProcessVariant7() {
        XCTAssertEqual(TokenStoreService().process("payload-7-tokenstore"), "payload-7-tokenstore:tok")
        XCTAssertEqual(TokenStoreService().checksum("payload-7-tokenstore"), 2796)
    }
}
