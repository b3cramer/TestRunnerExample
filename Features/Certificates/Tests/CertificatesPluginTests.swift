import XCTest
@testable import Certificates

final class CertificatesTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Certificates.identifier, "com.example.certificates")
    }

    func testServices() {
        XCTAssertEqual(Certificates.services.count, 3)
    }

    func testDisplayTitle() {
        let record = CertificatesRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Certificates A1")
    }

    func testValidateSucceeds() {
        let record = CertificatesRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = CertificatesRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = CertificatesRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = CertificatesRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = CertificatesRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Certificates V1")
    }

    func testRecordVariant2() {
        let record = CertificatesRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Certificates V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.4)
        let record = CertificatesRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Certificates V3")
    }

    func testRecordVariant4() {
        let record = CertificatesRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Certificates V4")
    }
}
