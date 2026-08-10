import XCTest
@testable import Verification

final class VerificationTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Verification.identifier, "com.example.verification")
    }

    func testServices() {
        XCTAssertEqual(Verification.services.count, 2)
    }

    func testDisplayTitle() {
        let record = VerificationRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Verification A1")
    }

    func testValidateSucceeds() {
        let record = VerificationRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = VerificationRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = VerificationRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = VerificationRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = VerificationRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Verification V1")
    }

    func testRecordVariant2() {
        let record = VerificationRecord(id: "V2", amount: 102.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Verification V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.9)
        let record = VerificationRecord(id: "V3", amount: 104.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Verification V3")
    }

    func testRecordVariant4() {
        let record = VerificationRecord(id: "V4", amount: 107.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Verification V4")
    }

    func testRecordVariant5() {
        let record = VerificationRecord(id: "V5", amount: 109.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Verification V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.2)
        let record = VerificationRecord(id: "V6", amount: 112.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Verification V6")
    }

    func testRecordVariant7() {
        let record = VerificationRecord(id: "V7", amount: 114.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Verification V7")
    }

    func testRecordVariant8() {
        let record = VerificationRecord(id: "V8", amount: 117.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Verification V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 0.5)
        let record = VerificationRecord(id: "V9", amount: 119.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Verification V9")
    }

    func testRecordVariant10() {
        let record = VerificationRecord(id: "V10", amount: 122.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Verification V10")
    }

    func testRecordVariant11() {
        let record = VerificationRecord(id: "V11", amount: 124.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Verification V11")
    }

    func testRecordVariant12() {
        Thread.sleep(forTimeInterval: 0.8)
        let record = VerificationRecord(id: "V12", amount: 127.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Verification V12")
    }

    func testRecordVariant13() {
        let record = VerificationRecord(id: "V13", amount: 129.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Verification V13")
    }
}
