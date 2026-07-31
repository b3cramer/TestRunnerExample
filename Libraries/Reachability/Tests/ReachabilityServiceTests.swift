import XCTest
@testable import Reachability

final class ReachabilityServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(ReachabilityService.identifier, "com.example.reachability")
    }

    func testVersion() {
        XCTAssertEqual(ReachabilityService.version, 5)
    }

    func testProcess() {
        XCTAssertEqual(ReachabilityService().process("Request-42"), "Request-42:rea")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(ReachabilityService().checksum(""), 971)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(ReachabilityConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(ReachabilityConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(ReachabilityService.upstream.count, 1)
    }
}
