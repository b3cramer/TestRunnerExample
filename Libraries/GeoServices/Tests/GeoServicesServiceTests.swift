import XCTest
@testable import GeoServices

final class GeoServicesServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(GeoServicesService.identifier, "com.example.geoservices")
    }

    func testVersion() {
        XCTAssertEqual(GeoServicesService.version, 5)
    }

    func testProcess() {
        XCTAssertEqual(GeoServicesService().process("Request-42"), "geo:24-tseuqeR")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(GeoServicesService().checksum(""), 882)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(GeoServicesConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(GeoServicesConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(GeoServicesService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(GeoServicesService().process("payload-1-geoservices"), "geo:secivresoeg-1-daolyap")
        XCTAssertEqual(GeoServicesService().checksum("payload-1-geoservices"), 2950)
    }

    func testProcessVariant2() {
        XCTAssertEqual(GeoServicesService().process("payload-2-geoservices"), "geo:secivresoeg-2-daolyap")
        XCTAssertEqual(GeoServicesService().checksum("payload-2-geoservices"), 2951)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.6)
        XCTAssertEqual(GeoServicesService().process("payload-3-geoservices"), "geo:secivresoeg-3-daolyap")
        XCTAssertEqual(GeoServicesService().checksum("payload-3-geoservices"), 2952)
    }

    func testProcessVariant4() {
        XCTAssertEqual(GeoServicesService().process("payload-4-geoservices"), "geo:secivresoeg-4-daolyap")
        XCTAssertEqual(GeoServicesService().checksum("payload-4-geoservices"), 2953)
    }

    func testProcessVariant5() {
        XCTAssertEqual(GeoServicesService().process("payload-5-geoservices"), "geo:secivresoeg-5-daolyap")
        XCTAssertEqual(GeoServicesService().checksum("payload-5-geoservices"), 2954)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 0.9)
        XCTAssertEqual(GeoServicesService().process("payload-6-geoservices"), "geo:secivresoeg-6-daolyap")
        XCTAssertEqual(GeoServicesService().checksum("payload-6-geoservices"), 2955)
    }
}
