import XCTest
@testable import RemoteConfig

final class RemoteConfigServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(RemoteConfigService.identifier, "com.example.remoteconfig")
    }

    func testVersion() {
        XCTAssertEqual(RemoteConfigService.version, 4)
    }

    func testProcess() {
        XCTAssertEqual(RemoteConfigService().process("Request-42"), "Request-42:rem")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(RemoteConfigService().checksum(""), 831)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(RemoteConfigConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(RemoteConfigConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(RemoteConfigService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(RemoteConfigService().process("payload-1-remoteconfig"), "payload-1-remoteconfig:rem")
        XCTAssertEqual(RemoteConfigService().checksum("payload-1-remoteconfig"), 2998)
    }

    func testProcessVariant2() {
        XCTAssertEqual(RemoteConfigService().process("payload-2-remoteconfig"), "payload-2-remoteconfig:rem")
        XCTAssertEqual(RemoteConfigService().checksum("payload-2-remoteconfig"), 2999)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.5)
        XCTAssertEqual(RemoteConfigService().process("payload-3-remoteconfig"), "payload-3-remoteconfig:rem")
        XCTAssertEqual(RemoteConfigService().checksum("payload-3-remoteconfig"), 3000)
    }

    func testProcessVariant4() {
        XCTAssertEqual(RemoteConfigService().process("payload-4-remoteconfig"), "payload-4-remoteconfig:rem")
        XCTAssertEqual(RemoteConfigService().checksum("payload-4-remoteconfig"), 3001)
    }

    func testProcessVariant5() {
        XCTAssertEqual(RemoteConfigService().process("payload-5-remoteconfig"), "payload-5-remoteconfig:rem")
        XCTAssertEqual(RemoteConfigService().checksum("payload-5-remoteconfig"), 3002)
    }
}
