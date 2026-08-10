import XCTest
@testable import FraudAlerts

final class FraudAlertsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(FraudAlerts.identifier, "com.example.fraudalerts")
    }

    func testServices() {
        XCTAssertEqual(FraudAlerts.services.count, 1)
    }

    func testDisplayTitle() {
        let record = FraudAlertsRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "FraudAlerts A1")
    }

    func testValidateSucceeds() {
        let record = FraudAlertsRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = FraudAlertsRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }
}
