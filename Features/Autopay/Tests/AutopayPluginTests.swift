import XCTest
@testable import Autopay

final class AutopayTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Autopay.identifier, "com.example.autopay")
    }

    func testServices() {
        XCTAssertEqual(Autopay.services.count, 3)
    }

    func testDisplayTitle() {
        let record = AutopayRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Autopay A1")
    }

    func testValidateSucceeds() {
        let record = AutopayRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = AutopayRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = AutopayRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = AutopayRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }
}
