import XCTest
@testable import PDFRendering

final class PDFRenderingServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(PDFRenderingService.identifier, "com.example.pdfrendering")
    }

    func testVersion() {
        XCTAssertEqual(PDFRenderingService.version, 9)
    }

    func testProcess() {
        XCTAssertEqual(PDFRenderingService().process("Request-42"), "pdf:24-tseuqeR")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(PDFRenderingService().checksum(""), 602)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(PDFRenderingConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(PDFRenderingConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(PDFRenderingService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(PDFRenderingService().process("payload-1-pdfrendering"), "pdf:gnirednerfdp-1-daolyap")
        XCTAssertEqual(PDFRenderingService().checksum("payload-1-pdfrendering"), 2759)
    }
}
