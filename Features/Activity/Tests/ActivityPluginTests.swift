import XCTest
@testable import Activity

final class ActivityTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Activity.identifier, "com.example.activity")
    }

    func testServices() {
        XCTAssertEqual(Activity.services.count, 2)
    }

    func testDisplayTitle() {
        let record = ActivityRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Activity A1")
    }

    func testValidateSucceeds() {
        let record = ActivityRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = ActivityRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = ActivityRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = ActivityRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 5.0000, accuracy: 0.001)
    }
}
