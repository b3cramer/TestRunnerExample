import XCTest
@testable import AccountOpening

final class AccountOpeningTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(AccountOpening.identifier, "com.example.accountopening")
    }

    func testServices() {
        XCTAssertEqual(AccountOpening.services.count, 1)
    }

    func testDisplayTitle() {
        let record = AccountOpeningRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "AccountOpening A1")
    }

    func testValidateSucceeds() {
        let record = AccountOpeningRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = AccountOpeningRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = AccountOpeningRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }
}
