import XCTest
@testable import ImageCache

final class ImageCacheServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(ImageCacheService.identifier, "com.example.imagecache")
    }

    func testVersion() {
        XCTAssertEqual(ImageCacheService.version, 2)
    }

    func testProcess() {
        XCTAssertEqual(ImageCacheService().process("Request-42"), "ima:24-tseuqeR")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(ImageCacheService().checksum(""), 614)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(ImageCacheConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(ImageCacheConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(ImageCacheService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(ImageCacheService().process("payload-1-imagecache"), "ima:ehcacegami-1-daolyap")
        XCTAssertEqual(ImageCacheService().checksum("payload-1-imagecache"), 2514)
    }

    func testProcessVariant2() {
        XCTAssertEqual(ImageCacheService().process("payload-2-imagecache"), "ima:ehcacegami-2-daolyap")
        XCTAssertEqual(ImageCacheService().checksum("payload-2-imagecache"), 2515)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.8)
        XCTAssertEqual(ImageCacheService().process("payload-3-imagecache"), "ima:ehcacegami-3-daolyap")
        XCTAssertEqual(ImageCacheService().checksum("payload-3-imagecache"), 2516)
    }
}
