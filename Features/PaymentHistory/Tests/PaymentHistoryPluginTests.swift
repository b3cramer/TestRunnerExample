import XCTest
@testable import PaymentHistory

final class PaymentHistoryTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(PaymentHistory.identifier, "com.example.paymenthistory")
    }

    func testServices() {
        XCTAssertEqual(PaymentHistory.services.count, 2)
    }

    func testDisplayTitle() {
        let record = PaymentHistoryRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "PaymentHistory A1")
    }

    func testValidateSucceeds() {
        let record = PaymentHistoryRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = PaymentHistoryRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = PaymentHistoryRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = PaymentHistoryRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 5.0000, accuracy: 0.001)
    }
}
