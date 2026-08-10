import XCTest
@testable import LanguageSettings

final class LanguageSettingsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(LanguageSettings.identifier, "com.example.languagesettings")
    }

    func testServices() {
        XCTAssertEqual(LanguageSettings.services.count, 2)
    }

    func testDisplayTitle() {
        let record = LanguageSettingsRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "LanguageSettings A1")
    }

    func testValidateSucceeds() {
        let record = LanguageSettingsRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = LanguageSettingsRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = LanguageSettingsRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = LanguageSettingsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 5.0000, accuracy: 0.001)
    }
}
