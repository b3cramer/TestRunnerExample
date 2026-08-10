import XCTest
@testable import Transfers

final class TransfersTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Transfers.identifier, "com.example.transfers")
    }

    func testServices() {
        XCTAssertEqual(Transfers.services.count, 2)
    }

    func testDisplayTitle() {
        let record = TransfersRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Transfers A1")
    }

    func testValidateSucceeds() {
        let record = TransfersRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = TransfersRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = TransfersRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = TransfersRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testLinkedModules() {
        XCTAssertEqual(Transfers.linkedModules.count, 1)
    }

    func testRecordVariant1() {
        let record = TransfersRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Transfers V1")
    }

    func testRecordVariant2() {
        let record = TransfersRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Transfers V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.4)
        let record = TransfersRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Transfers V3")
    }

    func testRecordVariant4() {
        let record = TransfersRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Transfers V4")
    }

    func testRecordVariant5() {
        let record = TransfersRecord(id: "V5", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Transfers V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.7)
        let record = TransfersRecord(id: "V6", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Transfers V6")
    }

    func testRecordVariant7() {
        let record = TransfersRecord(id: "V7", amount: 24.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Transfers V7")
    }

    func testRecordVariant8() {
        let record = TransfersRecord(id: "V8", amount: 27.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Transfers V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 2.0)
        let record = TransfersRecord(id: "V9", amount: 29.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Transfers V9")
    }

    func testRecordVariant10() {
        let record = TransfersRecord(id: "V10", amount: 32.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Transfers V10")
    }

    func testRecordVariant11() {
        let record = TransfersRecord(id: "V11", amount: 34.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Transfers V11")
    }
}
