import XCTest
@testable import Settings

final class SettingsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Settings.identifier, "com.example.settings")
    }

    func testServices() {
        XCTAssertEqual(Settings.services.count, 3)
    }

    func testDisplayTitle() {
        let record = SettingsRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Settings A1")
    }

    func testValidateSucceeds() {
        let record = SettingsRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = SettingsRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = SettingsRecord(id: "A1", amount: -1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = SettingsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 5.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = SettingsRecord(id: "V1", amount: -0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Settings V1")
    }

    func testRecordVariant2() {
        let record = SettingsRecord(id: "V2", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Settings V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.8)
        let record = SettingsRecord(id: "V3", amount: 4.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Settings V3")
    }

    func testRecordVariant4() {
        let record = SettingsRecord(id: "V4", amount: 7.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Settings V4")
    }

    func testRecordVariant5() {
        let record = SettingsRecord(id: "V5", amount: 9.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Settings V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.1)
        let record = SettingsRecord(id: "V6", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Settings V6")
    }

    func testRecordVariant7() {
        let record = SettingsRecord(id: "V7", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Settings V7")
    }

    func testRecordVariant8() {
        let record = SettingsRecord(id: "V8", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Settings V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.4)
        let record = SettingsRecord(id: "V9", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Settings V9")
    }

    func testRecordVariant10() {
        let record = SettingsRecord(id: "V10", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Settings V10")
    }
}
