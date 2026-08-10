import XCTest
@testable import MerchantDisputes

final class MerchantDisputesTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(MerchantDisputes.identifier, "com.example.merchantdisputes")
    }

    func testServices() {
        XCTAssertEqual(MerchantDisputes.services.count, 3)
    }

    func testDisplayTitle() {
        let record = MerchantDisputesRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "MerchantDisputes A1")
    }

    func testValidateSucceeds() {
        let record = MerchantDisputesRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = MerchantDisputesRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = MerchantDisputesRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = MerchantDisputesRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 4.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = MerchantDisputesRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "MerchantDisputes V1")
    }

    func testRecordVariant2() {
        let record = MerchantDisputesRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "MerchantDisputes V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.2)
        let record = MerchantDisputesRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "MerchantDisputes V3")
    }

    func testRecordVariant4() {
        let record = MerchantDisputesRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "MerchantDisputes V4")
    }

    func testRecordVariant5() {
        let record = MerchantDisputesRecord(id: "V5", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "MerchantDisputes V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.5)
        let record = MerchantDisputesRecord(id: "V6", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "MerchantDisputes V6")
    }

    func testRecordVariant7() {
        let record = MerchantDisputesRecord(id: "V7", amount: 24.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "MerchantDisputes V7")
    }

    func testRecordVariant8() {
        let record = MerchantDisputesRecord(id: "V8", amount: 27.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "MerchantDisputes V8")
    }
}
