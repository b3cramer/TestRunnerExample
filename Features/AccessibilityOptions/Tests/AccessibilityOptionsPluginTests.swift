import XCTest
@testable import AccessibilityOptions

final class AccessibilityOptionsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(AccessibilityOptions.identifier, "com.example.accessibilityoptions")
    }

    func testServices() {
        XCTAssertEqual(AccessibilityOptions.services.count, 1)
    }

    func testDisplayTitle() {
        let record = AccessibilityOptionsRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "AccessibilityOptions A1")
    }

    func testValidateSucceeds() {
        let record = AccessibilityOptionsRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = AccessibilityOptionsRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = AccessibilityOptionsRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = AccessibilityOptionsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 3.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = AccessibilityOptionsRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "AccessibilityOptions V1")
    }

    func testRecordVariant2() {
        let record = AccessibilityOptionsRecord(id: "V2", amount: 102.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccessibilityOptions V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.1)
        let record = AccessibilityOptionsRecord(id: "V3", amount: 104.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccessibilityOptions V3")
    }

    func testRecordVariant4() {
        let record = AccessibilityOptionsRecord(id: "V4", amount: 107.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccessibilityOptions V4")
    }

    func testRecordVariant5() {
        let record = AccessibilityOptionsRecord(id: "V5", amount: 109.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "AccessibilityOptions V5")
    }
}
