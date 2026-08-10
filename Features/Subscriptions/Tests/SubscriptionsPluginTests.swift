import XCTest
@testable import Subscriptions

final class SubscriptionsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Subscriptions.identifier, "com.example.subscriptions")
    }

    func testServices() {
        XCTAssertEqual(Subscriptions.services.count, 2)
    }

    func testDisplayTitle() {
        let record = SubscriptionsRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Subscriptions A1")
    }

    func testValidateSucceeds() {
        let record = SubscriptionsRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = SubscriptionsRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = SubscriptionsRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = SubscriptionsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = SubscriptionsRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Subscriptions V1")
    }

    func testRecordVariant2() {
        let record = SubscriptionsRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Subscriptions V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.4)
        let record = SubscriptionsRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Subscriptions V3")
    }

    func testRecordVariant4() {
        let record = SubscriptionsRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Subscriptions V4")
    }

    func testRecordVariant5() {
        let record = SubscriptionsRecord(id: "V5", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Subscriptions V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.7)
        let record = SubscriptionsRecord(id: "V6", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Subscriptions V6")
    }

    func testRecordVariant7() {
        let record = SubscriptionsRecord(id: "V7", amount: 24.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Subscriptions V7")
    }

    func testRecordVariant8() {
        let record = SubscriptionsRecord(id: "V8", amount: 27.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Subscriptions V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 2.0)
        let record = SubscriptionsRecord(id: "V9", amount: 29.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Subscriptions V9")
    }

    func testRecordVariant10() {
        let record = SubscriptionsRecord(id: "V10", amount: 32.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Subscriptions V10")
    }

    func testRecordVariant11() {
        let record = SubscriptionsRecord(id: "V11", amount: 34.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Subscriptions V11")
    }

    func testRecordVariant12() {
        Thread.sleep(forTimeInterval: 0.3)
        let record = SubscriptionsRecord(id: "V12", amount: 37.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Subscriptions V12")
    }
}
