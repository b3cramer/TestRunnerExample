import XCTest
@testable import ThemeSettings

final class ThemeSettingsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(ThemeSettings.identifier, "com.example.themesettings")
    }

    func testServices() {
        XCTAssertEqual(ThemeSettings.services.count, 3)
    }

    func testDisplayTitle() {
        let record = ThemeSettingsRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "ThemeSettings A1")
    }

    func testValidateSucceeds() {
        let record = ThemeSettingsRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = ThemeSettingsRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = ThemeSettingsRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = ThemeSettingsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 5.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = ThemeSettingsRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "ThemeSettings V1")
    }
}
