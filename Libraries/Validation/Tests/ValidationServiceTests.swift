import XCTest
@testable import Validation

final class ValidationServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(ValidationService.identifier, "com.example.validation")
    }

    func testVersion() {
        XCTAssertEqual(ValidationService.version, 2)
    }

    func testProcess() {
        XCTAssertEqual(ValidationService().process("Request-42"), "val:request-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(ValidationService().checksum(""), 201)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(ValidationConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(ValidationConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(ValidationService.upstream.count, 1)
    }
}
