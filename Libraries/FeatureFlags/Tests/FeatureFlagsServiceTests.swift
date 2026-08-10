import XCTest
@testable import FeatureFlags

final class FeatureFlagsServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(FeatureFlagsService.identifier, "com.example.featureflags")
    }

    func testVersion() {
        XCTAssertEqual(FeatureFlagsService.version, 5)
    }

    func testProcess() {
        XCTAssertEqual(FeatureFlagsService().process("Request-42"), "Request-42:fea")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(FeatureFlagsService().checksum(""), 15)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(FeatureFlagsConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(FeatureFlagsConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(FeatureFlagsService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(FeatureFlagsService().process("payload-1-featureflags"), "payload-1-featureflags:fea")
        XCTAssertEqual(FeatureFlagsService().checksum("payload-1-featureflags"), 2173)
    }

    func testProcessVariant2() {
        XCTAssertEqual(FeatureFlagsService().process("payload-2-featureflags"), "payload-2-featureflags:fea")
        XCTAssertEqual(FeatureFlagsService().checksum("payload-2-featureflags"), 2174)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.9)
        XCTAssertEqual(FeatureFlagsService().process("payload-3-featureflags"), "payload-3-featureflags:fea")
        XCTAssertEqual(FeatureFlagsService().checksum("payload-3-featureflags"), 2175)
    }

    func testProcessVariant4() {
        XCTAssertEqual(FeatureFlagsService().process("payload-4-featureflags"), "payload-4-featureflags:fea")
        XCTAssertEqual(FeatureFlagsService().checksum("payload-4-featureflags"), 2176)
    }

    func testProcessVariant5() {
        XCTAssertEqual(FeatureFlagsService().process("payload-5-featureflags"), "payload-5-featureflags:fea")
        XCTAssertEqual(FeatureFlagsService().checksum("payload-5-featureflags"), 2177)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 0.2)
        XCTAssertEqual(FeatureFlagsService().process("payload-6-featureflags"), "payload-6-featureflags:fea")
        XCTAssertEqual(FeatureFlagsService().checksum("payload-6-featureflags"), 2178)
    }

    func testProcessVariant7() {
        XCTAssertEqual(FeatureFlagsService().process("payload-7-featureflags"), "payload-7-featureflags:fea")
        XCTAssertEqual(FeatureFlagsService().checksum("payload-7-featureflags"), 2179)
    }

    func testProcessVariant8() {
        XCTAssertEqual(FeatureFlagsService().process("payload-8-featureflags"), "payload-8-featureflags:fea")
        XCTAssertEqual(FeatureFlagsService().checksum("payload-8-featureflags"), 2180)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 0.5)
        XCTAssertEqual(FeatureFlagsService().process("payload-9-featureflags"), "payload-9-featureflags:fea")
        XCTAssertEqual(FeatureFlagsService().checksum("payload-9-featureflags"), 2181)
    }
}
