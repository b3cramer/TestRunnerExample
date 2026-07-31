import XCTest
@testable import BalanceTransfers

final class BalanceTransfersTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(BalanceTransfers.identifier, "com.example.balancetransfers")
    }

    func testServices() {
        XCTAssertEqual(BalanceTransfers.services.count, 1)
    }

    func testDisplayTitle() {
        let record = BalanceTransfersRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "BalanceTransfers A1")
    }

    func testValidateSucceeds() {
        let record = BalanceTransfersRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = BalanceTransfersRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = BalanceTransfersRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = BalanceTransfersRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 3.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = BalanceTransfersRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "BalanceTransfers V1")
    }
}
