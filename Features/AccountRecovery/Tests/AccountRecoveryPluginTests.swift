import XCTest
@testable import AccountRecovery

final class AccountRecoveryTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(AccountRecovery.identifier, "com.example.accountrecovery")
    }

    func testServices() {
        XCTAssertEqual(AccountRecovery.services.count, 1)
    }

    func testDisplayTitle() {
        let record = AccountRecoveryRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "AccountRecovery A1")
    }

    func testValidateSucceeds() {
        let record = AccountRecoveryRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = AccountRecoveryRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = AccountRecoveryRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = AccountRecoveryRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = AccountRecoveryRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountRecovery V1")
    }

    func testRecordVariant2() {
        let record = AccountRecoveryRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountRecovery V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.9)
        let record = AccountRecoveryRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountRecovery V3")
    }

    func testRecordVariant4() {
        let record = AccountRecoveryRecord(id: "V4", amount: 8.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountRecovery V4")
    }

    func testRecordVariant5() {
        let record = AccountRecoveryRecord(id: "V5", amount: 10.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountRecovery V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.2)
        let record = AccountRecoveryRecord(id: "V6", amount: 13.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountRecovery V6")
    }

    func testRecordVariant7() {
        let record = AccountRecoveryRecord(id: "V7", amount: 15.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccountRecovery V7")
    }
}
