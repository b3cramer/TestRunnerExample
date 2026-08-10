import XCTest
@testable import Accounts

final class AccountsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Accounts.identifier, "com.example.accounts")
    }

    func testServices() {
        XCTAssertEqual(Accounts.services.count, 3)
    }

    func testDisplayTitle() {
        let record = AccountsRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Accounts A1")
    }

    func testValidateSucceeds() {
        let record = AccountsRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = AccountsRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = AccountsRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }
}
