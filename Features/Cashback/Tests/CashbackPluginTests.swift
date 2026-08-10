import XCTest
@testable import Cashback

final class CashbackTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Cashback.identifier, "com.example.cashback")
    }

    func testServices() {
        XCTAssertEqual(Cashback.services.count, 3)
    }

    func testDisplayTitle() {
        let record = CashbackRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Cashback A1")
    }

    func testValidateSucceeds() {
        let record = CashbackRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = CashbackRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = CashbackRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = CashbackRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 4.0000, accuracy: 0.001)
    }
}
