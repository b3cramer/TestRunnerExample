import XCTest
@testable import Mortgage

final class MortgageTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Mortgage.identifier, "com.example.mortgage")
    }

    func testServices() {
        XCTAssertEqual(Mortgage.services.count, 1)
    }

    func testDisplayTitle() {
        let record = MortgageRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Mortgage A1")
    }

    func testValidateSucceeds() {
        let record = MortgageRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = MortgageRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = MortgageRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = MortgageRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 5.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = MortgageRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Mortgage V1")
    }

    func testRecordVariant2() {
        let record = MortgageRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Mortgage V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.3)
        let record = MortgageRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Mortgage V3")
    }
}
