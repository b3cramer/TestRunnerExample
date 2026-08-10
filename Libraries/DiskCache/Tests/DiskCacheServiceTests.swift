import XCTest
@testable import DiskCache

final class DiskCacheServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(DiskCacheService.identifier, "com.example.diskcache")
    }

    func testVersion() {
        XCTAssertEqual(DiskCacheService.version, 1)
    }

    func testProcess() {
        XCTAssertEqual(DiskCacheService().process("Request-42"), "dis:REQUEST-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(DiskCacheService().checksum(""), 652)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(DiskCacheConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(DiskCacheConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(DiskCacheService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(DiskCacheService().process("payload-1-diskcache"), "dis:PAYLOAD-1-DISKCACHE")
        XCTAssertEqual(DiskCacheService().checksum("payload-1-diskcache"), 2464)
    }

    func testProcessVariant2() {
        XCTAssertEqual(DiskCacheService().process("payload-2-diskcache"), "dis:PAYLOAD-2-DISKCACHE")
        XCTAssertEqual(DiskCacheService().checksum("payload-2-diskcache"), 2465)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.6)
        XCTAssertEqual(DiskCacheService().process("payload-3-diskcache"), "dis:PAYLOAD-3-DISKCACHE")
        XCTAssertEqual(DiskCacheService().checksum("payload-3-diskcache"), 2466)
    }

    func testProcessVariant4() {
        XCTAssertEqual(DiskCacheService().process("payload-4-diskcache"), "dis:PAYLOAD-4-DISKCACHE")
        XCTAssertEqual(DiskCacheService().checksum("payload-4-diskcache"), 2467)
    }

    func testProcessVariant5() {
        XCTAssertEqual(DiskCacheService().process("payload-5-diskcache"), "dis:PAYLOAD-5-DISKCACHE")
        XCTAssertEqual(DiskCacheService().checksum("payload-5-diskcache"), 2468)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.9)
        XCTAssertEqual(DiskCacheService().process("payload-6-diskcache"), "dis:PAYLOAD-6-DISKCACHE")
        XCTAssertEqual(DiskCacheService().checksum("payload-6-diskcache"), 2469)
    }

    func testProcessVariant7() {
        XCTAssertEqual(DiskCacheService().process("payload-7-diskcache"), "dis:PAYLOAD-7-DISKCACHE")
        XCTAssertEqual(DiskCacheService().checksum("payload-7-diskcache"), 2470)
    }

    func testProcessVariant8() {
        XCTAssertEqual(DiskCacheService().process("payload-8-diskcache"), "dis:PAYLOAD-8-DISKCACHE")
        XCTAssertEqual(DiskCacheService().checksum("payload-8-diskcache"), 2471)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 0.2)
        XCTAssertEqual(DiskCacheService().process("payload-9-diskcache"), "dis:PAYLOAD-9-DISKCACHE")
        XCTAssertEqual(DiskCacheService().checksum("payload-9-diskcache"), 2472)
    }

    func testProcessVariant10() {
        XCTAssertEqual(DiskCacheService().process("payload-10-diskcache"), "dis:PAYLOAD-10-DISKCACHE")
        XCTAssertEqual(DiskCacheService().checksum("payload-10-diskcache"), 2512)
    }

    func testProcessVariant11() {
        XCTAssertEqual(DiskCacheService().process("payload-11-diskcache"), "dis:PAYLOAD-11-DISKCACHE")
        XCTAssertEqual(DiskCacheService().checksum("payload-11-diskcache"), 2513)
    }
}
