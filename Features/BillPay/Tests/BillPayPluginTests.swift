import XCTest
@testable import BillPay

final class BillPayTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(BillPay.identifier, "com.example.billpay")
    }

    func testServices() {
        XCTAssertEqual(BillPay.services.count, 1)
    }

    func testDisplayTitle() {
        let record = BillPayRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "BillPay A1")
    }

    func testValidateSucceeds() {
        let record = BillPayRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = BillPayRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = BillPayRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = BillPayRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 3.0000, accuracy: 0.001)
    }
}
