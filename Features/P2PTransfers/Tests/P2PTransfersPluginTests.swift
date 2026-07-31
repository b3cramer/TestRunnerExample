import XCTest
@testable import P2PTransfers

final class P2PTransfersTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(P2PTransfers.identifier, "com.example.p2ptransfers")
    }

    func testServices() {
        XCTAssertEqual(P2PTransfers.services.count, 3)
    }

    func testDisplayTitle() {
        let record = P2PTransfersRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "P2PTransfers A1")
    }

    func testValidateSucceeds() {
        let record = P2PTransfersRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = P2PTransfersRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = P2PTransfersRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = P2PTransfersRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 2.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = P2PTransfersRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "P2PTransfers V1")
    }

    func testRecordVariant2() {
        let record = P2PTransfersRecord(id: "V2", amount: 102.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "P2PTransfers V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.5)
        let record = P2PTransfersRecord(id: "V3", amount: 104.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "P2PTransfers V3")
    }

    func testRecordVariant4() {
        let record = P2PTransfersRecord(id: "V4", amount: 107.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "P2PTransfers V4")
    }

    func testRecordVariant5() {
        let record = P2PTransfersRecord(id: "V5", amount: 109.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "P2PTransfers V5")
    }
}
