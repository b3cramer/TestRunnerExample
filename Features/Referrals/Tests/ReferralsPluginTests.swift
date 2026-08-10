import XCTest
@testable import Referrals

final class ReferralsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Referrals.identifier, "com.example.referrals")
    }

    func testServices() {
        XCTAssertEqual(Referrals.services.count, 2)
    }

    func testDisplayTitle() {
        let record = ReferralsRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Referrals A1")
    }

    func testValidateSucceeds() {
        let record = ReferralsRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = ReferralsRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = ReferralsRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = ReferralsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 4.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = ReferralsRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Referrals V1")
    }

    func testRecordVariant2() {
        let record = ReferralsRecord(id: "V2", amount: 102.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Referrals V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.7)
        let record = ReferralsRecord(id: "V3", amount: 104.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Referrals V3")
    }

    func testRecordVariant4() {
        let record = ReferralsRecord(id: "V4", amount: 107.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Referrals V4")
    }

    func testRecordVariant5() {
        let record = ReferralsRecord(id: "V5", amount: 109.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Referrals V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.0)
        let record = ReferralsRecord(id: "V6", amount: 112.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Referrals V6")
    }

    func testRecordVariant7() {
        let record = ReferralsRecord(id: "V7", amount: 114.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Referrals V7")
    }

    func testRecordVariant8() {
        let record = ReferralsRecord(id: "V8", amount: 117.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Referrals V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.3)
        let record = ReferralsRecord(id: "V9", amount: 119.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Referrals V9")
    }
}
