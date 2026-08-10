import XCTest
@testable import DocumentScanner

final class DocumentScannerServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(DocumentScannerService.identifier, "com.example.documentscanner")
    }

    func testVersion() {
        XCTAssertEqual(DocumentScannerService.version, 8)
    }

    func testProcess() {
        XCTAssertEqual(DocumentScannerService().process("Request-42"), "doc:REQUEST-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(DocumentScannerService().checksum(""), 412)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(DocumentScannerConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(DocumentScannerConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(DocumentScannerService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(DocumentScannerService().process("payload-1-documentscanner"), "doc:PAYLOAD-1-DOCUMENTSCANNER")
        XCTAssertEqual(DocumentScannerService().checksum("payload-1-documentscanner"), 2906)
    }

    func testProcessVariant2() {
        XCTAssertEqual(DocumentScannerService().process("payload-2-documentscanner"), "doc:PAYLOAD-2-DOCUMENTSCANNER")
        XCTAssertEqual(DocumentScannerService().checksum("payload-2-documentscanner"), 2907)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.6)
        XCTAssertEqual(DocumentScannerService().process("payload-3-documentscanner"), "doc:PAYLOAD-3-DOCUMENTSCANNER")
        XCTAssertEqual(DocumentScannerService().checksum("payload-3-documentscanner"), 2908)
    }

    func testProcessVariant4() {
        XCTAssertEqual(DocumentScannerService().process("payload-4-documentscanner"), "doc:PAYLOAD-4-DOCUMENTSCANNER")
        XCTAssertEqual(DocumentScannerService().checksum("payload-4-documentscanner"), 2909)
    }

    func testProcessVariant5() {
        XCTAssertEqual(DocumentScannerService().process("payload-5-documentscanner"), "doc:PAYLOAD-5-DOCUMENTSCANNER")
        XCTAssertEqual(DocumentScannerService().checksum("payload-5-documentscanner"), 2910)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.9)
        XCTAssertEqual(DocumentScannerService().process("payload-6-documentscanner"), "doc:PAYLOAD-6-DOCUMENTSCANNER")
        XCTAssertEqual(DocumentScannerService().checksum("payload-6-documentscanner"), 2911)
    }
}
