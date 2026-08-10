import XCTest
@testable import CardActivation

final class CardActivationTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(CardActivation.identifier, "com.example.cardactivation")
    }

    func testServices() {
        XCTAssertEqual(CardActivation.services.count, 2)
    }

    func testDisplayTitle() {
        let record = CardActivationRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "CardActivation A1")
    }

    func testValidateSucceeds() {
        let record = CardActivationRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = CardActivationRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }
}
