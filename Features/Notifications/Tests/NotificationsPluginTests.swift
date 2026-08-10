import XCTest
@testable import Notifications

final class NotificationsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Notifications.identifier, "com.example.notifications")
    }

    func testServices() {
        XCTAssertEqual(Notifications.services.count, 2)
    }

    func testDisplayTitle() {
        let record = NotificationsRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Notifications A1")
    }

    func testValidateSucceeds() {
        let record = NotificationsRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = NotificationsRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }
}
