import XCTest
@testable import SavingsGoals

final class SavingsGoalsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(SavingsGoals.identifier, "com.example.savingsgoals")
    }

    func testServices() {
        XCTAssertEqual(SavingsGoals.services.count, 1)
    }

    func testDisplayTitle() {
        let record = SavingsGoalsRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "SavingsGoals A1")
    }

    func testValidateSucceeds() {
        let record = SavingsGoalsRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = SavingsGoalsRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = SavingsGoalsRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = SavingsGoalsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testLinkedModules() {
        XCTAssertEqual(SavingsGoals.linkedModules.count, 1)
    }

    func testRecordVariant1() {
        let record = SavingsGoalsRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "SavingsGoals V1")
    }

    func testRecordVariant2() {
        let record = SavingsGoalsRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SavingsGoals V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.4)
        let record = SavingsGoalsRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SavingsGoals V3")
    }

    func testRecordVariant4() {
        let record = SavingsGoalsRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SavingsGoals V4")
    }

    func testRecordVariant5() {
        let record = SavingsGoalsRecord(id: "V5", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SavingsGoals V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.7)
        let record = SavingsGoalsRecord(id: "V6", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SavingsGoals V6")
    }

    func testRecordVariant7() {
        let record = SavingsGoalsRecord(id: "V7", amount: 24.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SavingsGoals V7")
    }

    func testRecordVariant8() {
        let record = SavingsGoalsRecord(id: "V8", amount: 27.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SavingsGoals V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 2.0)
        let record = SavingsGoalsRecord(id: "V9", amount: 29.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SavingsGoals V9")
    }

    func testRecordVariant10() {
        let record = SavingsGoalsRecord(id: "V10", amount: 32.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SavingsGoals V10")
    }

    func testRecordVariant11() {
        let record = SavingsGoalsRecord(id: "V11", amount: 34.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SavingsGoals V11")
    }
}
