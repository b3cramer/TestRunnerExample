import XCTest
@testable import Cards

final class CardsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Cards.identifier, "com.example.cards")
    }

    func testServices() {
        XCTAssertEqual(Cards.services.count, 2)
    }

    func testDisplayTitle() {
        let record = CardsRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Cards A1")
    }

    func testValidateSucceeds() {
        let record = CardsRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = CardsRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = CardsRecord(id: "A1", amount: -1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = CardsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = CardsRecord(id: "V1", amount: -0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Cards V1")
    }

    func testRecordVariant2() {
        let record = CardsRecord(id: "V2", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Cards V2")
    }
}
