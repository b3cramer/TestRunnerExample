import XCTest
@testable import WireTransfers

final class WireTransfersTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(WireTransfers.identifier, "com.example.wiretransfers")
    }

    func testServices() {
        XCTAssertEqual(WireTransfers.services.count, 3)
    }

    func testDisplayTitle() {
        let record = WireTransfersRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "WireTransfers A1")
    }

    func testValidateSucceeds() {
        let record = WireTransfersRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = WireTransfersRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = WireTransfersRecord(id: "A1", amount: -1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = WireTransfersRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = WireTransfersRecord(id: "V1", amount: -0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "WireTransfers V1")
    }

    func testRecordVariant2() {
        let record = WireTransfersRecord(id: "V2", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "WireTransfers V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.4)
        let record = WireTransfersRecord(id: "V3", amount: 4.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "WireTransfers V3")
    }

    func testRecordVariant4() {
        let record = WireTransfersRecord(id: "V4", amount: 7.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "WireTransfers V4")
    }

    func testRecordVariant5() {
        let record = WireTransfersRecord(id: "V5", amount: 9.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "WireTransfers V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.7)
        let record = WireTransfersRecord(id: "V6", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "WireTransfers V6")
    }
}
