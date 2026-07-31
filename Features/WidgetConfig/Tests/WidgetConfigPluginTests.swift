import XCTest
@testable import WidgetConfig

final class WidgetConfigTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(WidgetConfig.identifier, "com.example.widgetconfig")
    }

    func testServices() {
        XCTAssertEqual(WidgetConfig.services.count, 3)
    }

    func testDisplayTitle() {
        let record = WidgetConfigRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "WidgetConfig A1")
    }

    func testValidateSucceeds() {
        let record = WidgetConfigRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = WidgetConfigRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = WidgetConfigRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }
}
