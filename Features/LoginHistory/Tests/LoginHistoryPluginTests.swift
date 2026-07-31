import XCTest
@testable import LoginHistory

final class LoginHistoryTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(LoginHistory.identifier, "com.example.loginhistory")
    }

    func testServices() {
        XCTAssertEqual(LoginHistory.services.count, 2)
    }

    func testDisplayTitle() {
        let record = LoginHistoryRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "LoginHistory A1")
    }

    func testValidateSucceeds() {
        let record = LoginHistoryRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = LoginHistoryRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = LoginHistoryRecord(id: "A1", amount: -1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = LoginHistoryRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 5.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = LoginHistoryRecord(id: "V1", amount: -0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "LoginHistory V1")
    }

    func testRecordVariant2() {
        let record = LoginHistoryRecord(id: "V2", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "LoginHistory V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.8)
        let record = LoginHistoryRecord(id: "V3", amount: 4.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "LoginHistory V3")
    }

    func testRecordVariant4() {
        let record = LoginHistoryRecord(id: "V4", amount: 7.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "LoginHistory V4")
    }

    func testRecordVariant5() {
        let record = LoginHistoryRecord(id: "V5", amount: 9.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "LoginHistory V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.1)
        let record = LoginHistoryRecord(id: "V6", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "LoginHistory V6")
    }

    func testRecordVariant7() {
        let record = LoginHistoryRecord(id: "V7", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "LoginHistory V7")
    }

    func testRecordVariant8() {
        let record = LoginHistoryRecord(id: "V8", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "LoginHistory V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.4)
        let record = LoginHistoryRecord(id: "V9", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "LoginHistory V9")
    }

    func testRecordVariant10() {
        let record = LoginHistoryRecord(id: "V10", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "LoginHistory V10")
    }
}
