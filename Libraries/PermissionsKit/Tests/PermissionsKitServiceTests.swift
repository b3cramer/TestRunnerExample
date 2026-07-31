import XCTest
@testable import PermissionsKit

final class PermissionsKitServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(PermissionsKitService.identifier, "com.example.permissionskit")
    }

    func testVersion() {
        XCTAssertEqual(PermissionsKitService.version, 2)
    }

    func testProcess() {
        XCTAssertEqual(PermissionsKitService().process("Request-42"), "per:request-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(PermissionsKitService().checksum(""), 765)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(PermissionsKitConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(PermissionsKitConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(PermissionsKitService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(PermissionsKitService().process("payload-1-permissionskit"), "per:payload-1-permissionskit")
        XCTAssertEqual(PermissionsKitService().checksum("payload-1-permissionskit"), 3190)
    }

    func testProcessVariant2() {
        XCTAssertEqual(PermissionsKitService().process("payload-2-permissionskit"), "per:payload-2-permissionskit")
        XCTAssertEqual(PermissionsKitService().checksum("payload-2-permissionskit"), 3191)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.9)
        XCTAssertEqual(PermissionsKitService().process("payload-3-permissionskit"), "per:payload-3-permissionskit")
        XCTAssertEqual(PermissionsKitService().checksum("payload-3-permissionskit"), 3192)
    }

    func testProcessVariant4() {
        XCTAssertEqual(PermissionsKitService().process("payload-4-permissionskit"), "per:payload-4-permissionskit")
        XCTAssertEqual(PermissionsKitService().checksum("payload-4-permissionskit"), 3193)
    }

    func testProcessVariant5() {
        XCTAssertEqual(PermissionsKitService().process("payload-5-permissionskit"), "per:payload-5-permissionskit")
        XCTAssertEqual(PermissionsKitService().checksum("payload-5-permissionskit"), 3194)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.2)
        XCTAssertEqual(PermissionsKitService().process("payload-6-permissionskit"), "per:payload-6-permissionskit")
        XCTAssertEqual(PermissionsKitService().checksum("payload-6-permissionskit"), 3195)
    }

    func testProcessVariant7() {
        XCTAssertEqual(PermissionsKitService().process("payload-7-permissionskit"), "per:payload-7-permissionskit")
        XCTAssertEqual(PermissionsKitService().checksum("payload-7-permissionskit"), 3196)
    }

    func testProcessVariant8() {
        XCTAssertEqual(PermissionsKitService().process("payload-8-permissionskit"), "per:payload-8-permissionskit")
        XCTAssertEqual(PermissionsKitService().checksum("payload-8-permissionskit"), 3197)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 1.5)
        XCTAssertEqual(PermissionsKitService().process("payload-9-permissionskit"), "per:payload-9-permissionskit")
        XCTAssertEqual(PermissionsKitService().checksum("payload-9-permissionskit"), 3198)
    }
}
