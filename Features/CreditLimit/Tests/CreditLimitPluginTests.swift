import XCTest
@testable import CreditLimit

final class CreditLimitTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(CreditLimit.identifier, "com.example.creditlimit")
    }

    func testServices() {
        XCTAssertEqual(CreditLimit.services.count, 2)
    }

    func testDisplayTitle() {
        let record = CreditLimitRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "CreditLimit A1")
    }

    func testValidateSucceeds() {
        let record = CreditLimitRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = CreditLimitRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = CreditLimitRecord(id: "A1", amount: -1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = CreditLimitRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = CreditLimitRecord(id: "V1", amount: -0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditLimit V1")
    }

    func testRecordVariant2() {
        let record = CreditLimitRecord(id: "V2", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditLimit V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.4)
        let record = CreditLimitRecord(id: "V3", amount: 4.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditLimit V3")
    }

    func testRecordVariant4() {
        let record = CreditLimitRecord(id: "V4", amount: 7.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditLimit V4")
    }

    func testRecordVariant5() {
        let record = CreditLimitRecord(id: "V5", amount: 9.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditLimit V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.7)
        let record = CreditLimitRecord(id: "V6", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditLimit V6")
    }

    func testRecordVariant7() {
        let record = CreditLimitRecord(id: "V7", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditLimit V7")
    }

    func testRecordVariant8() {
        let record = CreditLimitRecord(id: "V8", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditLimit V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.0)
        let record = CreditLimitRecord(id: "V9", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditLimit V9")
    }

    func testRecordVariant10() {
        let record = CreditLimitRecord(id: "V10", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditLimit V10")
    }
}
