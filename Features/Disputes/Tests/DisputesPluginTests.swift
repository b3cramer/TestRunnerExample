import XCTest
@testable import Disputes

final class DisputesTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Disputes.identifier, "com.example.disputes")
    }

    func testServices() {
        XCTAssertEqual(Disputes.services.count, 2)
    }

    func testDisplayTitle() {
        let record = DisputesRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Disputes A1")
    }

    func testValidateSucceeds() {
        let record = DisputesRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = DisputesRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = DisputesRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = DisputesRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 4.0000, accuracy: 0.001)
    }
}
