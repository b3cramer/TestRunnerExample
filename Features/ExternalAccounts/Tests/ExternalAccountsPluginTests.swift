import XCTest
@testable import ExternalAccounts

final class ExternalAccountsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(ExternalAccounts.identifier, "com.example.externalaccounts")
    }

    func testServices() {
        XCTAssertEqual(ExternalAccounts.services.count, 2)
    }

    func testDisplayTitle() {
        let record = ExternalAccountsRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "ExternalAccounts A1")
    }

    func testValidateSucceeds() {
        let record = ExternalAccountsRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = ExternalAccountsRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }
}
