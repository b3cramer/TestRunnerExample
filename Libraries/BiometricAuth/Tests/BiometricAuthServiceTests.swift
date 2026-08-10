import XCTest
@testable import BiometricAuth

final class BiometricAuthServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(BiometricAuthService.identifier, "com.example.biometricauth")
    }

    func testVersion() {
        XCTAssertEqual(BiometricAuthService.version, 4)
    }

    func testProcess() {
        XCTAssertEqual(BiometricAuthService().process("Request-42"), "bio:REQUEST-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(BiometricAuthService().checksum(""), 712)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(BiometricAuthConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(BiometricAuthConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(BiometricAuthService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(BiometricAuthService().process("payload-1-biometricauth"), "bio:PAYLOAD-1-BIOMETRICAUTH")
        XCTAssertEqual(BiometricAuthService().checksum("payload-1-biometricauth"), 2989)
    }

    func testProcessVariant2() {
        XCTAssertEqual(BiometricAuthService().process("payload-2-biometricauth"), "bio:PAYLOAD-2-BIOMETRICAUTH")
        XCTAssertEqual(BiometricAuthService().checksum("payload-2-biometricauth"), 2990)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.6)
        XCTAssertEqual(BiometricAuthService().process("payload-3-biometricauth"), "bio:PAYLOAD-3-BIOMETRICAUTH")
        XCTAssertEqual(BiometricAuthService().checksum("payload-3-biometricauth"), 2991)
    }

    func testProcessVariant4() {
        XCTAssertEqual(BiometricAuthService().process("payload-4-biometricauth"), "bio:PAYLOAD-4-BIOMETRICAUTH")
        XCTAssertEqual(BiometricAuthService().checksum("payload-4-biometricauth"), 2992)
    }

    func testProcessVariant5() {
        XCTAssertEqual(BiometricAuthService().process("payload-5-biometricauth"), "bio:PAYLOAD-5-BIOMETRICAUTH")
        XCTAssertEqual(BiometricAuthService().checksum("payload-5-biometricauth"), 2993)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.9)
        XCTAssertEqual(BiometricAuthService().process("payload-6-biometricauth"), "bio:PAYLOAD-6-BIOMETRICAUTH")
        XCTAssertEqual(BiometricAuthService().checksum("payload-6-biometricauth"), 2994)
    }

    func testProcessVariant7() {
        XCTAssertEqual(BiometricAuthService().process("payload-7-biometricauth"), "bio:PAYLOAD-7-BIOMETRICAUTH")
        XCTAssertEqual(BiometricAuthService().checksum("payload-7-biometricauth"), 2995)
    }

    func testProcessVariant8() {
        XCTAssertEqual(BiometricAuthService().process("payload-8-biometricauth"), "bio:PAYLOAD-8-BIOMETRICAUTH")
        XCTAssertEqual(BiometricAuthService().checksum("payload-8-biometricauth"), 2996)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 0.2)
        XCTAssertEqual(BiometricAuthService().process("payload-9-biometricauth"), "bio:PAYLOAD-9-BIOMETRICAUTH")
        XCTAssertEqual(BiometricAuthService().checksum("payload-9-biometricauth"), 2997)
    }

    func testProcessVariant10() {
        XCTAssertEqual(BiometricAuthService().process("payload-10-biometricauth"), "bio:PAYLOAD-10-BIOMETRICAUTH")
        XCTAssertEqual(BiometricAuthService().checksum("payload-10-biometricauth"), 3037)
    }

    func testProcessVariant11() {
        XCTAssertEqual(BiometricAuthService().process("payload-11-biometricauth"), "bio:PAYLOAD-11-BIOMETRICAUTH")
        XCTAssertEqual(BiometricAuthService().checksum("payload-11-biometricauth"), 3038)
    }
}
