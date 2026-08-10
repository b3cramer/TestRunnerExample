import XCTest
@testable import AutoLoans

final class AutoLoansTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(AutoLoans.identifier, "com.example.autoloans")
    }

    func testServices() {
        XCTAssertEqual(AutoLoans.services.count, 3)
    }

    func testDisplayTitle() {
        let record = AutoLoansRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "AutoLoans A1")
    }

    func testValidateSucceeds() {
        let record = AutoLoansRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = AutoLoansRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = AutoLoansRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = AutoLoansRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 3.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = AutoLoansRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "AutoLoans V1")
    }

    func testRecordVariant2() {
        let record = AutoLoansRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AutoLoans V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.6)
        let record = AutoLoansRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AutoLoans V3")
    }

    func testRecordVariant4() {
        let record = AutoLoansRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AutoLoans V4")
    }

    func testRecordVariant5() {
        let record = AutoLoansRecord(id: "V5", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AutoLoans V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.9)
        let record = AutoLoansRecord(id: "V6", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AutoLoans V6")
    }

    func testRecordVariant7() {
        let record = AutoLoansRecord(id: "V7", amount: 24.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AutoLoans V7")
    }

    func testRecordVariant8() {
        let record = AutoLoansRecord(id: "V8", amount: 27.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AutoLoans V8")
    }
}
