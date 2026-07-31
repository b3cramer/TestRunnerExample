import XCTest
@testable import Crypto

final class CryptoServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(CryptoService.identifier, "com.example.crypto")
    }

    func testVersion() {
        XCTAssertEqual(CryptoService.version, 8)
    }

    func testProcess() {
        XCTAssertEqual(CryptoService().process("Request-42"), "Request-42:cry")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(CryptoService().checksum(""), 243)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(CryptoConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(CryptoConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(CryptoService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(CryptoService().process("payload-1-crypto"), "payload-1-crypto:cry")
        XCTAssertEqual(CryptoService().checksum("payload-1-crypto"), 1801)
    }

    func testProcessVariant2() {
        XCTAssertEqual(CryptoService().process("payload-2-crypto"), "payload-2-crypto:cry")
        XCTAssertEqual(CryptoService().checksum("payload-2-crypto"), 1802)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.7)
        XCTAssertEqual(CryptoService().process("payload-3-crypto"), "payload-3-crypto:cry")
        XCTAssertEqual(CryptoService().checksum("payload-3-crypto"), 1803)
    }

    func testProcessVariant4() {
        XCTAssertEqual(CryptoService().process("payload-4-crypto"), "payload-4-crypto:cry")
        XCTAssertEqual(CryptoService().checksum("payload-4-crypto"), 1804)
    }

    func testProcessVariant5() {
        XCTAssertEqual(CryptoService().process("payload-5-crypto"), "payload-5-crypto:cry")
        XCTAssertEqual(CryptoService().checksum("payload-5-crypto"), 1805)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.0)
        XCTAssertEqual(CryptoService().process("payload-6-crypto"), "payload-6-crypto:cry")
        XCTAssertEqual(CryptoService().checksum("payload-6-crypto"), 1806)
    }

    func testProcessVariant7() {
        XCTAssertEqual(CryptoService().process("payload-7-crypto"), "payload-7-crypto:cry")
        XCTAssertEqual(CryptoService().checksum("payload-7-crypto"), 1807)
    }

    func testProcessVariant8() {
        XCTAssertEqual(CryptoService().process("payload-8-crypto"), "payload-8-crypto:cry")
        XCTAssertEqual(CryptoService().checksum("payload-8-crypto"), 1808)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 1.3)
        XCTAssertEqual(CryptoService().process("payload-9-crypto"), "payload-9-crypto:cry")
        XCTAssertEqual(CryptoService().checksum("payload-9-crypto"), 1809)
    }

    func testProcessVariant10() {
        XCTAssertEqual(CryptoService().process("payload-10-crypto"), "payload-10-crypto:cry")
        XCTAssertEqual(CryptoService().checksum("payload-10-crypto"), 1849)
    }

    func testProcessVariant11() {
        XCTAssertEqual(CryptoService().process("payload-11-crypto"), "payload-11-crypto:cry")
        XCTAssertEqual(CryptoService().checksum("payload-11-crypto"), 1850)
    }

    func testProcessVariant12() {
        Thread.sleep(forTimeInterval: 1.6)
        XCTAssertEqual(CryptoService().process("payload-12-crypto"), "payload-12-crypto:cry")
        XCTAssertEqual(CryptoService().checksum("payload-12-crypto"), 1851)
    }
}
