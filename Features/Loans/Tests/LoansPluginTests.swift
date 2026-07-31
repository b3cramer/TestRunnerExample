import XCTest
@testable import Loans

final class LoansTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Loans.identifier, "com.example.loans")
    }

    func testServices() {
        XCTAssertEqual(Loans.services.count, 3)
    }

    func testDisplayTitle() {
        let record = LoansRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Loans A1")
    }

    func testValidateSucceeds() {
        let record = LoansRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = LoansRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = LoansRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = LoansRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = LoansRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Loans V1")
    }

    func testRecordVariant2() {
        let record = LoansRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Loans V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.9)
        let record = LoansRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Loans V3")
    }

    func testRecordVariant4() {
        let record = LoansRecord(id: "V4", amount: 8.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Loans V4")
    }

    func testRecordVariant5() {
        let record = LoansRecord(id: "V5", amount: 10.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Loans V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.2)
        let record = LoansRecord(id: "V6", amount: 13.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Loans V6")
    }

    func testRecordVariant7() {
        let record = LoansRecord(id: "V7", amount: 15.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Loans V7")
    }
}
