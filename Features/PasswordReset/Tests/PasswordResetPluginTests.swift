import XCTest
@testable import PasswordReset

final class PasswordResetTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(PasswordReset.identifier, "com.example.passwordreset")
    }

    func testServices() {
        XCTAssertEqual(PasswordReset.services.count, 3)
    }

    func testDisplayTitle() {
        let record = PasswordResetRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "PasswordReset A1")
    }

    func testValidateSucceeds() {
        let record = PasswordResetRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = PasswordResetRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = PasswordResetRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = PasswordResetRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = PasswordResetRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "PasswordReset V1")
    }

    func testRecordVariant2() {
        let record = PasswordResetRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PasswordReset V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.9)
        let record = PasswordResetRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PasswordReset V3")
    }
}
