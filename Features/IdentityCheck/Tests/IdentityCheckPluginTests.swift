import XCTest
@testable import IdentityCheck

final class IdentityCheckTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(IdentityCheck.identifier, "com.example.identitycheck")
    }

    func testServices() {
        XCTAssertEqual(IdentityCheck.services.count, 2)
    }

    func testDisplayTitle() {
        let record = IdentityCheckRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "IdentityCheck A1")
    }

    func testValidateSucceeds() {
        let record = IdentityCheckRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = IdentityCheckRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = IdentityCheckRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = IdentityCheckRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 2.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = IdentityCheckRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "IdentityCheck V1")
    }

    func testRecordVariant2() {
        let record = IdentityCheckRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "IdentityCheck V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.0)
        let record = IdentityCheckRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "IdentityCheck V3")
    }

    func testRecordVariant4() {
        let record = IdentityCheckRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "IdentityCheck V4")
    }

    func testRecordVariant5() {
        let record = IdentityCheckRecord(id: "V5", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "IdentityCheck V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.3)
        let record = IdentityCheckRecord(id: "V6", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "IdentityCheck V6")
    }

    func testRecordVariant7() {
        let record = IdentityCheckRecord(id: "V7", amount: 24.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "IdentityCheck V7")
    }

    func testRecordVariant8() {
        let record = IdentityCheckRecord(id: "V8", amount: 27.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "IdentityCheck V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.6)
        let record = IdentityCheckRecord(id: "V9", amount: 29.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "IdentityCheck V9")
    }

    func testRecordVariant10() {
        let record = IdentityCheckRecord(id: "V10", amount: 32.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "IdentityCheck V10")
    }

    func testRecordVariant11() {
        let record = IdentityCheckRecord(id: "V11", amount: 34.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "IdentityCheck V11")
    }

    func testRecordVariant12() {
        Thread.sleep(forTimeInterval: 1.9)
        let record = IdentityCheckRecord(id: "V12", amount: 37.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "IdentityCheck V12")
    }
}
