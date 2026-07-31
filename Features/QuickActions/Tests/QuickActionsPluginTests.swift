import XCTest
@testable import QuickActions

final class QuickActionsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(QuickActions.identifier, "com.example.quickactions")
    }

    func testServices() {
        XCTAssertEqual(QuickActions.services.count, 3)
    }

    func testDisplayTitle() {
        let record = QuickActionsRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "QuickActions A1")
    }

    func testValidateSucceeds() {
        let record = QuickActionsRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = QuickActionsRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = QuickActionsRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = QuickActionsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = QuickActionsRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "QuickActions V1")
    }

    func testRecordVariant2() {
        let record = QuickActionsRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "QuickActions V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.9)
        let record = QuickActionsRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "QuickActions V3")
    }
}
