import XCTest
@testable import Offers

final class OffersTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Offers.identifier, "com.example.offers")
    }

    func testServices() {
        XCTAssertEqual(Offers.services.count, 2)
    }

    func testDisplayTitle() {
        let record = OffersRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Offers A1")
    }

    func testValidateSucceeds() {
        let record = OffersRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = OffersRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = OffersRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = OffersRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 2.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = OffersRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Offers V1")
    }

    func testRecordVariant2() {
        let record = OffersRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Offers V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.5)
        let record = OffersRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Offers V3")
    }

    func testRecordVariant4() {
        let record = OffersRecord(id: "V4", amount: 8.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Offers V4")
    }

    func testRecordVariant5() {
        let record = OffersRecord(id: "V5", amount: 10.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Offers V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.8)
        let record = OffersRecord(id: "V6", amount: 13.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Offers V6")
    }

    func testRecordVariant7() {
        let record = OffersRecord(id: "V7", amount: 15.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Offers V7")
    }
}
