import XCTest
@testable import AccountSecurity

final class AccountSecurityTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(AccountSecurity.identifier, "com.example.accountsecurity")
    }

    func testServices() {
        XCTAssertEqual(AccountSecurity.services.count, 3)
    }

    func testDisplayTitle() {
        let record = AccountSecurityRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "AccountSecurity A1")
    }

    func testValidateSucceeds() {
        let record = AccountSecurityRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = AccountSecurityRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = AccountSecurityRecord(id: "A1", amount: -1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = AccountSecurityRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 4.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = AccountSecurityRecord(id: "V1", amount: -0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountSecurity V1")
    }

    func testRecordVariant2() {
        let record = AccountSecurityRecord(id: "V2", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountSecurity V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.2)
        let record = AccountSecurityRecord(id: "V3", amount: 4.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountSecurity V3")
    }

    func testRecordVariant4() {
        let record = AccountSecurityRecord(id: "V4", amount: 7.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountSecurity V4")
    }

    func testRecordVariant5() {
        let record = AccountSecurityRecord(id: "V5", amount: 9.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountSecurity V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.5)
        let record = AccountSecurityRecord(id: "V6", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountSecurity V6")
    }

    func testRecordVariant7() {
        let record = AccountSecurityRecord(id: "V7", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountSecurity V7")
    }

    func testRecordVariant8() {
        let record = AccountSecurityRecord(id: "V8", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountSecurity V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.8)
        let record = AccountSecurityRecord(id: "V9", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountSecurity V9")
    }

    func testRecordVariant10() {
        let record = AccountSecurityRecord(id: "V10", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountSecurity V10")
    }
}
