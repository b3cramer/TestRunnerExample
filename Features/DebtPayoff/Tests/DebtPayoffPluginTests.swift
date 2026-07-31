import XCTest
@testable import DebtPayoff

final class DebtPayoffTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(DebtPayoff.identifier, "com.example.debtpayoff")
    }

    func testServices() {
        XCTAssertEqual(DebtPayoff.services.count, 3)
    }

    func testDisplayTitle() {
        let record = DebtPayoffRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "DebtPayoff A1")
    }

    func testValidateSucceeds() {
        let record = DebtPayoffRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = DebtPayoffRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = DebtPayoffRecord(id: "A1", amount: -1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = DebtPayoffRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 4.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = DebtPayoffRecord(id: "V1", amount: -0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "DebtPayoff V1")
    }

    func testRecordVariant2() {
        let record = DebtPayoffRecord(id: "V2", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DebtPayoff V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.2)
        let record = DebtPayoffRecord(id: "V3", amount: 4.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DebtPayoff V3")
    }

    func testRecordVariant4() {
        let record = DebtPayoffRecord(id: "V4", amount: 7.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DebtPayoff V4")
    }

    func testRecordVariant5() {
        let record = DebtPayoffRecord(id: "V5", amount: 9.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DebtPayoff V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.5)
        let record = DebtPayoffRecord(id: "V6", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DebtPayoff V6")
    }
}
