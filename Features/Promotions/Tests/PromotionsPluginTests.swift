import XCTest
@testable import Promotions

final class PromotionsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Promotions.identifier, "com.example.promotions")
    }

    func testServices() {
        XCTAssertEqual(Promotions.services.count, 2)
    }

    func testDisplayTitle() {
        let record = PromotionsRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Promotions A1")
    }

    func testValidateSucceeds() {
        let record = PromotionsRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = PromotionsRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = PromotionsRecord(id: "A1", amount: -1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = PromotionsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 4.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = PromotionsRecord(id: "V1", amount: -0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Promotions V1")
    }

    func testRecordVariant2() {
        let record = PromotionsRecord(id: "V2", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Promotions V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.2)
        let record = PromotionsRecord(id: "V3", amount: 4.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Promotions V3")
    }

    func testRecordVariant4() {
        let record = PromotionsRecord(id: "V4", amount: 7.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Promotions V4")
    }

    func testRecordVariant5() {
        let record = PromotionsRecord(id: "V5", amount: 9.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Promotions V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.5)
        let record = PromotionsRecord(id: "V6", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Promotions V6")
    }
}
