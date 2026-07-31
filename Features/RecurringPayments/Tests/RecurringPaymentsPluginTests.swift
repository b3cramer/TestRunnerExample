import XCTest
@testable import RecurringPayments

final class RecurringPaymentsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(RecurringPayments.identifier, "com.example.recurringpayments")
    }

    func testServices() {
        XCTAssertEqual(RecurringPayments.services.count, 3)
    }

    func testDisplayTitle() {
        let record = RecurringPaymentsRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "RecurringPayments A1")
    }

    func testValidateSucceeds() {
        let record = RecurringPaymentsRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = RecurringPaymentsRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = RecurringPaymentsRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = RecurringPaymentsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 4.0000, accuracy: 0.001)
    }
}
