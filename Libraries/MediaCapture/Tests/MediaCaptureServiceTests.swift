import XCTest
@testable import MediaCapture

final class MediaCaptureServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(MediaCaptureService.identifier, "com.example.mediacapture")
    }

    func testVersion() {
        XCTAssertEqual(MediaCaptureService.version, 1)
    }

    func testProcess() {
        XCTAssertEqual(MediaCaptureService().process("Request-42"), "med:request-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(MediaCaptureService().checksum(""), 53)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(MediaCaptureConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(MediaCaptureConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(MediaCaptureService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(MediaCaptureService().process("payload-1-mediacapture"), "med:payload-1-mediacapture")
        XCTAssertEqual(MediaCaptureService().checksum("payload-1-mediacapture"), 2206)
    }

    func testProcessVariant2() {
        XCTAssertEqual(MediaCaptureService().process("payload-2-mediacapture"), "med:payload-2-mediacapture")
        XCTAssertEqual(MediaCaptureService().checksum("payload-2-mediacapture"), 2207)
    }
}
