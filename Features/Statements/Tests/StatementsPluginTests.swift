import XCTest
@testable import Statements

final class StatementsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Statements.identifier, "com.example.statements")
    }

    func testServices() {
        XCTAssertEqual(Statements.services.count, 3)
    }

    func testDisplayTitle() {
        let record = StatementsRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Statements A1")
    }

    func testValidateSucceeds() {
        let record = StatementsRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = StatementsRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = StatementsRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = StatementsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 4.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = StatementsRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Statements V1")
    }

    func testRecordVariant2() {
        let record = StatementsRecord(id: "V2", amount: 102.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Statements V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.7)
        let record = StatementsRecord(id: "V3", amount: 104.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Statements V3")
    }

    func testRecordVariant4() {
        let record = StatementsRecord(id: "V4", amount: 107.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Statements V4")
    }

    func testRecordVariant5() {
        let record = StatementsRecord(id: "V5", amount: 109.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Statements V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.0)
        let record = StatementsRecord(id: "V6", amount: 112.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Statements V6")
    }

    func testRecordVariant7() {
        let record = StatementsRecord(id: "V7", amount: 114.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Statements V7")
    }

    func testRecordVariant8() {
        let record = StatementsRecord(id: "V8", amount: 117.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Statements V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.3)
        let record = StatementsRecord(id: "V9", amount: 119.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Statements V9")
    }
}
