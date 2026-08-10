import XCTest
@testable import Authentication

final class AuthenticationServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(AuthenticationService.identifier, "com.example.authentication")
    }

    func testVersion() {
        XCTAssertEqual(AuthenticationService.version, 5)
    }

    func testProcess() {
        XCTAssertEqual(AuthenticationService().process("Request-42"), "aut:request-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(AuthenticationService().checksum(""), 125)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(AuthenticationConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(AuthenticationConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(AuthenticationService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(AuthenticationService().process("payload-1-authentication"), "aut:payload-1-authentication")
        XCTAssertEqual(AuthenticationService().checksum("payload-1-authentication"), 2514)
    }

    func testProcessVariant2() {
        XCTAssertEqual(AuthenticationService().process("payload-2-authentication"), "aut:payload-2-authentication")
        XCTAssertEqual(AuthenticationService().checksum("payload-2-authentication"), 2515)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.9)
        XCTAssertEqual(AuthenticationService().process("payload-3-authentication"), "aut:payload-3-authentication")
        XCTAssertEqual(AuthenticationService().checksum("payload-3-authentication"), 2516)
    }

    func testProcessVariant4() {
        XCTAssertEqual(AuthenticationService().process("payload-4-authentication"), "aut:payload-4-authentication")
        XCTAssertEqual(AuthenticationService().checksum("payload-4-authentication"), 2517)
    }

    func testProcessVariant5() {
        XCTAssertEqual(AuthenticationService().process("payload-5-authentication"), "aut:payload-5-authentication")
        XCTAssertEqual(AuthenticationService().checksum("payload-5-authentication"), 2518)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.2)
        XCTAssertEqual(AuthenticationService().process("payload-6-authentication"), "aut:payload-6-authentication")
        XCTAssertEqual(AuthenticationService().checksum("payload-6-authentication"), 2519)
    }

    func testProcessVariant7() {
        XCTAssertEqual(AuthenticationService().process("payload-7-authentication"), "aut:payload-7-authentication")
        XCTAssertEqual(AuthenticationService().checksum("payload-7-authentication"), 2520)
    }

    func testProcessVariant8() {
        XCTAssertEqual(AuthenticationService().process("payload-8-authentication"), "aut:payload-8-authentication")
        XCTAssertEqual(AuthenticationService().checksum("payload-8-authentication"), 2521)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 1.5)
        XCTAssertEqual(AuthenticationService().process("payload-9-authentication"), "aut:payload-9-authentication")
        XCTAssertEqual(AuthenticationService().checksum("payload-9-authentication"), 2522)
    }
}
