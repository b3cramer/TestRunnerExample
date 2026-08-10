import XCTest
@testable import TravelNotices

final class TravelNoticesTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(TravelNotices.identifier, "com.example.travelnotices")
    }

    func testServices() {
        XCTAssertEqual(TravelNotices.services.count, 3)
    }

    func testDisplayTitle() {
        let record = TravelNoticesRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "TravelNotices A1")
    }

    func testValidateSucceeds() {
        let record = TravelNoticesRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = TravelNoticesRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = TravelNoticesRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }
}
