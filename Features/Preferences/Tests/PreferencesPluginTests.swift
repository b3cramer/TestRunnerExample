import XCTest
@testable import Preferences

final class PreferencesTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Preferences.identifier, "com.example.preferences")
    }

    func testServices() {
        XCTAssertEqual(Preferences.services.count, 1)
    }

    func testDisplayTitle() {
        let record = PreferencesRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Preferences A1")
    }

    func testValidateSucceeds() {
        let record = PreferencesRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = PreferencesRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = PreferencesRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = PreferencesRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 5.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = PreferencesRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Preferences V1")
    }

    func testRecordVariant2() {
        let record = PreferencesRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Preferences V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.8)
        let record = PreferencesRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Preferences V3")
    }

    func testRecordVariant4() {
        let record = PreferencesRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Preferences V4")
    }
}
