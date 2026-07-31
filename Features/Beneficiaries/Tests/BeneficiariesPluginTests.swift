import XCTest
@testable import Beneficiaries

final class BeneficiariesTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Beneficiaries.identifier, "com.example.beneficiaries")
    }

    func testServices() {
        XCTAssertEqual(Beneficiaries.services.count, 1)
    }

    func testDisplayTitle() {
        let record = BeneficiariesRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Beneficiaries A1")
    }

    func testValidateSucceeds() {
        let record = BeneficiariesRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = BeneficiariesRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }
}
