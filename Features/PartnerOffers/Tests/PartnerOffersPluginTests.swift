import XCTest
@testable import PartnerOffers

final class PartnerOffersTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(PartnerOffers.identifier, "com.example.partneroffers")
    }

    func testServices() {
        XCTAssertEqual(PartnerOffers.services.count, 1)
    }

    func testDisplayTitle() {
        let record = PartnerOffersRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "PartnerOffers A1")
    }

    func testValidateSucceeds() {
        let record = PartnerOffersRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = PartnerOffersRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = PartnerOffersRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = PartnerOffersRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 3.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = PartnerOffersRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "PartnerOffers V1")
    }

    func testRecordVariant2() {
        let record = PartnerOffersRecord(id: "V2", amount: 102.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PartnerOffers V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.1)
        let record = PartnerOffersRecord(id: "V3", amount: 104.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PartnerOffers V3")
    }

    func testRecordVariant4() {
        let record = PartnerOffersRecord(id: "V4", amount: 107.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PartnerOffers V4")
    }

    func testRecordVariant5() {
        let record = PartnerOffersRecord(id: "V5", amount: 109.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PartnerOffers V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.4)
        let record = PartnerOffersRecord(id: "V6", amount: 112.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PartnerOffers V6")
    }

    func testRecordVariant7() {
        let record = PartnerOffersRecord(id: "V7", amount: 114.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PartnerOffers V7")
    }

    func testRecordVariant8() {
        let record = PartnerOffersRecord(id: "V8", amount: 117.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PartnerOffers V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.7)
        let record = PartnerOffersRecord(id: "V9", amount: 119.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PartnerOffers V9")
    }

    func testRecordVariant10() {
        let record = PartnerOffersRecord(id: "V10", amount: 122.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PartnerOffers V10")
    }

    func testRecordVariant11() {
        let record = PartnerOffersRecord(id: "V11", amount: 124.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PartnerOffers V11")
    }

    func testRecordVariant12() {
        Thread.sleep(forTimeInterval: 2.0)
        let record = PartnerOffersRecord(id: "V12", amount: 127.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PartnerOffers V12")
    }

    func testRecordVariant13() {
        let record = PartnerOffersRecord(id: "V13", amount: 129.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PartnerOffers V13")
    }
}
