import XCTest
@testable import RoundUps

final class RoundUpsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(RoundUps.identifier, "com.example.roundups")
    }

    func testServices() {
        XCTAssertEqual(RoundUps.services.count, 3)
    }

    func testDisplayTitle() {
        let record = RoundUpsRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "RoundUps A1")
    }

    func testValidateSucceeds() {
        let record = RoundUpsRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = RoundUpsRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = RoundUpsRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = RoundUpsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 2.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = RoundUpsRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "RoundUps V1")
    }

    func testRecordVariant2() {
        let record = RoundUpsRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "RoundUps V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.0)
        let record = RoundUpsRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "RoundUps V3")
    }

    func testRecordVariant4() {
        let record = RoundUpsRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "RoundUps V4")
    }

    func testRecordVariant5() {
        let record = RoundUpsRecord(id: "V5", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "RoundUps V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.3)
        let record = RoundUpsRecord(id: "V6", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "RoundUps V6")
    }

    func testRecordVariant7() {
        let record = RoundUpsRecord(id: "V7", amount: 24.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "RoundUps V7")
    }

    func testRecordVariant8() {
        let record = RoundUpsRecord(id: "V8", amount: 27.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "RoundUps V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.6)
        let record = RoundUpsRecord(id: "V9", amount: 29.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "RoundUps V9")
    }

    func testRecordVariant10() {
        let record = RoundUpsRecord(id: "V10", amount: 32.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "RoundUps V10")
    }

    func testRecordVariant11() {
        let record = RoundUpsRecord(id: "V11", amount: 34.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "RoundUps V11")
    }

    func testRecordVariant12() {
        Thread.sleep(forTimeInterval: 1.9)
        let record = RoundUpsRecord(id: "V12", amount: 37.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "RoundUps V12")
    }
}
