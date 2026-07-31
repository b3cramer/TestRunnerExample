import XCTest
@testable import RetryPolicy

final class RetryPolicyServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(RetryPolicyService.identifier, "com.example.retrypolicy")
    }

    func testVersion() {
        XCTAssertEqual(RetryPolicyService.version, 2)
    }

    func testProcess() {
        XCTAssertEqual(RetryPolicyService().process("Request-42"), "ret:24-tseuqeR")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(RetryPolicyService().checksum(""), 546)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(RetryPolicyConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(RetryPolicyConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(RetryPolicyService.upstream.count, 1)
    }
}
