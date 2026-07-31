import XCTest
@testable import DeepLinking

final class DeepLinkingServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(DeepLinkingService.identifier, "com.example.deeplinking")
    }

    func testVersion() {
        XCTAssertEqual(DeepLinkingService.version, 5)
    }

    func testProcess() {
        XCTAssertEqual(DeepLinkingService().process("Request-42"), "Request-42:dee")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(DeepLinkingService().checksum(""), 491)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(DeepLinkingConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(DeepLinkingConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(DeepLinkingService.upstream.count, 1)
    }
}
