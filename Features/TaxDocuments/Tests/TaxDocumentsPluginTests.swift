import XCTest
@testable import TaxDocuments

final class TaxDocumentsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(TaxDocuments.identifier, "com.example.taxdocuments")
    }

    func testServices() {
        XCTAssertEqual(TaxDocuments.services.count, 2)
    }

    func testDisplayTitle() {
        let record = TaxDocumentsRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "TaxDocuments A1")
    }

    func testValidateSucceeds() {
        let record = TaxDocumentsRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = TaxDocumentsRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = TaxDocumentsRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = TaxDocumentsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = TaxDocumentsRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "TaxDocuments V1")
    }

    func testRecordVariant2() {
        let record = TaxDocumentsRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TaxDocuments V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.4)
        let record = TaxDocumentsRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TaxDocuments V3")
    }

    func testRecordVariant4() {
        let record = TaxDocumentsRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TaxDocuments V4")
    }

    func testRecordVariant5() {
        let record = TaxDocumentsRecord(id: "V5", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TaxDocuments V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.7)
        let record = TaxDocumentsRecord(id: "V6", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TaxDocuments V6")
    }

    func testRecordVariant7() {
        let record = TaxDocumentsRecord(id: "V7", amount: 24.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TaxDocuments V7")
    }

    func testRecordVariant8() {
        let record = TaxDocumentsRecord(id: "V8", amount: 27.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TaxDocuments V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 2.0)
        let record = TaxDocumentsRecord(id: "V9", amount: 29.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TaxDocuments V9")
    }

    func testRecordVariant10() {
        let record = TaxDocumentsRecord(id: "V10", amount: 32.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TaxDocuments V10")
    }

    func testRecordVariant11() {
        let record = TaxDocumentsRecord(id: "V11", amount: 34.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TaxDocuments V11")
    }

    func testRecordVariant12() {
        Thread.sleep(forTimeInterval: 0.3)
        let record = TaxDocumentsRecord(id: "V12", amount: 37.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TaxDocuments V12")
    }
}
