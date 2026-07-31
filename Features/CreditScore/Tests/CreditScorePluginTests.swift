import XCTest
@testable import CreditScore

final class CreditScoreTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(CreditScore.identifier, "com.example.creditscore")
    }

    func testServices() {
        XCTAssertEqual(CreditScore.services.count, 2)
    }

    func testDisplayTitle() {
        let record = CreditScoreRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "CreditScore A1")
    }

    func testValidateSucceeds() {
        let record = CreditScoreRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = CreditScoreRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = CreditScoreRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = CreditScoreRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 2.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = CreditScoreRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditScore V1")
    }

    func testRecordVariant2() {
        let record = CreditScoreRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditScore V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.0)
        let record = CreditScoreRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditScore V3")
    }

    func testRecordVariant4() {
        let record = CreditScoreRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditScore V4")
    }

    func testRecordVariant5() {
        let record = CreditScoreRecord(id: "V5", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditScore V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.3)
        let record = CreditScoreRecord(id: "V6", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditScore V6")
    }

    func testRecordVariant7() {
        let record = CreditScoreRecord(id: "V7", amount: 24.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditScore V7")
    }

    func testRecordVariant8() {
        let record = CreditScoreRecord(id: "V8", amount: 27.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditScore V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.6)
        let record = CreditScoreRecord(id: "V9", amount: 29.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditScore V9")
    }

    func testRecordVariant10() {
        let record = CreditScoreRecord(id: "V10", amount: 32.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditScore V10")
    }

    func testRecordVariant11() {
        let record = CreditScoreRecord(id: "V11", amount: 34.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditScore V11")
    }

    func testRecordVariant12() {
        Thread.sleep(forTimeInterval: 1.9)
        let record = CreditScoreRecord(id: "V12", amount: 37.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditScore V12")
    }
}
