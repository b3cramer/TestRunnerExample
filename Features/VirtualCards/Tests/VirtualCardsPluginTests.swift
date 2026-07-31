import XCTest
@testable import VirtualCards

final class VirtualCardsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(VirtualCards.identifier, "com.example.virtualcards")
    }

    func testServices() {
        XCTAssertEqual(VirtualCards.services.count, 3)
    }

    func testDisplayTitle() {
        let record = VirtualCardsRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "VirtualCards A1")
    }

    func testValidateSucceeds() {
        let record = VirtualCardsRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = VirtualCardsRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }
}
