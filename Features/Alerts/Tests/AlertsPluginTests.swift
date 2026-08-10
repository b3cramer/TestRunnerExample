import XCTest
@testable import Alerts

final class AlertsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Alerts.identifier, "com.example.alerts")
    }

    func testServices() {
        XCTAssertEqual(Alerts.services.count, 2)
    }

    func testDisplayTitle() {
        let record = AlertsRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Alerts A1")
    }

    func testValidateSucceeds() {
        let record = AlertsRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = AlertsRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = AlertsRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = AlertsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 5.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = AlertsRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Alerts V1")
    }
}
