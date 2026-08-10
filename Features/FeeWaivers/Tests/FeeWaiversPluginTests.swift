import XCTest
@testable import FeeWaivers

final class FeeWaiversTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(FeeWaivers.identifier, "com.example.feewaivers")
    }

    func testServices() {
        XCTAssertEqual(FeeWaivers.services.count, 3)
    }

    func testDisplayTitle() {
        let record = FeeWaiversRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "FeeWaivers A1")
    }

    func testValidateSucceeds() {
        let record = FeeWaiversRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = FeeWaiversRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = FeeWaiversRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = FeeWaiversRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 4.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = FeeWaiversRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "FeeWaivers V1")
    }

    func testRecordVariant2() {
        let record = FeeWaiversRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "FeeWaivers V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.2)
        let record = FeeWaiversRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "FeeWaivers V3")
    }

    func testRecordVariant4() {
        let record = FeeWaiversRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "FeeWaivers V4")
    }

    func testRecordVariant5() {
        let record = FeeWaiversRecord(id: "V5", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "FeeWaivers V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.5)
        let record = FeeWaiversRecord(id: "V6", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "FeeWaivers V6")
    }

    func testRecordVariant7() {
        let record = FeeWaiversRecord(id: "V7", amount: 24.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "FeeWaivers V7")
    }

    func testRecordVariant8() {
        let record = FeeWaiversRecord(id: "V8", amount: 27.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "FeeWaivers V8")
    }
}
