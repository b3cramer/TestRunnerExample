import XCTest
@testable import CheckDeposit

final class CheckDepositTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(CheckDeposit.identifier, "com.example.checkdeposit")
    }

    func testServices() {
        XCTAssertEqual(CheckDeposit.services.count, 3)
    }

    func testDisplayTitle() {
        let record = CheckDepositRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "CheckDeposit A1")
    }

    func testValidateSucceeds() {
        let record = CheckDepositRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = CheckDepositRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = CheckDepositRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }
}
