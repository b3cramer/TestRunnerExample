import XCTest
@testable import PointsRedemption

final class PointsRedemptionTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(PointsRedemption.identifier, "com.example.pointsredemption")
    }

    func testServices() {
        XCTAssertEqual(PointsRedemption.services.count, 3)
    }

    func testDisplayTitle() {
        let record = PointsRedemptionRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "PointsRedemption A1")
    }

    func testValidateSucceeds() {
        let record = PointsRedemptionRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = PointsRedemptionRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = PointsRedemptionRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = PointsRedemptionRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 3.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = PointsRedemptionRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "PointsRedemption V1")
    }

    func testRecordVariant2() {
        let record = PointsRedemptionRecord(id: "V2", amount: 102.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PointsRedemption V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.1)
        let record = PointsRedemptionRecord(id: "V3", amount: 104.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PointsRedemption V3")
    }

    func testRecordVariant4() {
        let record = PointsRedemptionRecord(id: "V4", amount: 107.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PointsRedemption V4")
    }

    func testRecordVariant5() {
        let record = PointsRedemptionRecord(id: "V5", amount: 109.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PointsRedemption V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.4)
        let record = PointsRedemptionRecord(id: "V6", amount: 112.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PointsRedemption V6")
    }

    func testRecordVariant7() {
        let record = PointsRedemptionRecord(id: "V7", amount: 114.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PointsRedemption V7")
    }

    func testRecordVariant8() {
        let record = PointsRedemptionRecord(id: "V8", amount: 117.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PointsRedemption V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.7)
        let record = PointsRedemptionRecord(id: "V9", amount: 119.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "PointsRedemption V9")
    }
}
