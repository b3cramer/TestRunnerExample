import XCTest
@testable import RateLimiter

final class RateLimiterServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(RateLimiterService.identifier, "com.example.ratelimiter")
    }

    func testVersion() {
        XCTAssertEqual(RateLimiterService.version, 7)
    }

    func testProcess() {
        XCTAssertEqual(RateLimiterService().process("Request-42"), "rat:request-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(RateLimiterService().checksum(""), 581)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(RateLimiterConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(RateLimiterConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(RateLimiterService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(RateLimiterService().process("payload-1-ratelimiter"), "rat:payload-1-ratelimiter")
        XCTAssertEqual(RateLimiterService().checksum("payload-1-ratelimiter"), 2652)
    }

    func testProcessVariant2() {
        XCTAssertEqual(RateLimiterService().process("payload-2-ratelimiter"), "rat:payload-2-ratelimiter")
        XCTAssertEqual(RateLimiterService().checksum("payload-2-ratelimiter"), 2653)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.5)
        XCTAssertEqual(RateLimiterService().process("payload-3-ratelimiter"), "rat:payload-3-ratelimiter")
        XCTAssertEqual(RateLimiterService().checksum("payload-3-ratelimiter"), 2654)
    }

    func testProcessVariant4() {
        XCTAssertEqual(RateLimiterService().process("payload-4-ratelimiter"), "rat:payload-4-ratelimiter")
        XCTAssertEqual(RateLimiterService().checksum("payload-4-ratelimiter"), 2655)
    }

    func testProcessVariant5() {
        XCTAssertEqual(RateLimiterService().process("payload-5-ratelimiter"), "rat:payload-5-ratelimiter")
        XCTAssertEqual(RateLimiterService().checksum("payload-5-ratelimiter"), 2656)
    }
}
