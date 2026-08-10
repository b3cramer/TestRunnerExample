import XCTest
@testable import Rewards

final class RewardsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Rewards.identifier, "com.example.rewards")
    }

    func testServices() {
        XCTAssertEqual(Rewards.services.count, 2)
    }

    func testDisplayTitle() {
        let record = RewardsRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Rewards A1")
    }

    func testValidateSucceeds() {
        let record = RewardsRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = RewardsRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = RewardsRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = RewardsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 3.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = RewardsRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Rewards V1")
    }

    func testRecordVariant2() {
        let record = RewardsRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Rewards V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.6)
        let record = RewardsRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Rewards V3")
    }

    func testRecordVariant4() {
        let record = RewardsRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Rewards V4")
    }

    func testRecordVariant5() {
        let record = RewardsRecord(id: "V5", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Rewards V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.9)
        let record = RewardsRecord(id: "V6", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Rewards V6")
    }

    func testRecordVariant7() {
        let record = RewardsRecord(id: "V7", amount: 24.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Rewards V7")
    }

    func testRecordVariant8() {
        let record = RewardsRecord(id: "V8", amount: 27.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Rewards V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.2)
        let record = RewardsRecord(id: "V9", amount: 29.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Rewards V9")
    }

    func testRecordVariant10() {
        let record = RewardsRecord(id: "V10", amount: 32.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Rewards V10")
    }

    func testRecordVariant11() {
        let record = RewardsRecord(id: "V11", amount: 34.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Rewards V11")
    }

    func testRecordVariant12() {
        Thread.sleep(forTimeInterval: 1.5)
        let record = RewardsRecord(id: "V12", amount: 37.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Rewards V12")
    }
}
