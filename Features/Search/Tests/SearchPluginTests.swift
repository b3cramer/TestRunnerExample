import XCTest
@testable import Search

final class SearchTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Search.identifier, "com.example.search")
    }

    func testServices() {
        XCTAssertEqual(Search.services.count, 2)
    }

    func testDisplayTitle() {
        let record = SearchRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Search A1")
    }

    func testValidateSucceeds() {
        let record = SearchRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = SearchRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = SearchRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = SearchRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 3.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = SearchRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Search V1")
    }
}
