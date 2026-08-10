import XCTest
@testable import CardControls

final class CardControlsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(CardControls.identifier, "com.example.cardcontrols")
    }

    func testServices() {
        XCTAssertEqual(CardControls.services.count, 1)
    }

    func testDisplayTitle() {
        let record = CardControlsRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "CardControls A1")
    }

    func testValidateSucceeds() {
        let record = CardControlsRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = CardControlsRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = CardControlsRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = CardControlsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 2.0000, accuracy: 0.001)
    }

    func testLinkedModules() {
        XCTAssertEqual(CardControls.linkedModules.count, 1)
    }

    func testRecordVariant1() {
        let record = CardControlsRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "CardControls V1")
    }

    func testRecordVariant2() {
        let record = CardControlsRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CardControls V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.5)
        let record = CardControlsRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CardControls V3")
    }

    func testRecordVariant4() {
        let record = CardControlsRecord(id: "V4", amount: 8.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CardControls V4")
    }

    func testRecordVariant5() {
        let record = CardControlsRecord(id: "V5", amount: 10.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CardControls V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.8)
        let record = CardControlsRecord(id: "V6", amount: 13.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CardControls V6")
    }
}
