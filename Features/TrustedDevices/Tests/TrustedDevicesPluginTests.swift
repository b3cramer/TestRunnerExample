import XCTest
@testable import TrustedDevices

final class TrustedDevicesTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(TrustedDevices.identifier, "com.example.trusteddevices")
    }

    func testServices() {
        XCTAssertEqual(TrustedDevices.services.count, 1)
    }

    func testDisplayTitle() {
        let record = TrustedDevicesRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "TrustedDevices A1")
    }

    func testValidateSucceeds() {
        let record = TrustedDevicesRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = TrustedDevicesRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = TrustedDevicesRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = TrustedDevicesRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 2.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = TrustedDevicesRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "TrustedDevices V1")
    }

    func testRecordVariant2() {
        let record = TrustedDevicesRecord(id: "V2", amount: 102.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TrustedDevices V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.5)
        let record = TrustedDevicesRecord(id: "V3", amount: 104.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TrustedDevices V3")
    }

    func testRecordVariant4() {
        let record = TrustedDevicesRecord(id: "V4", amount: 107.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TrustedDevices V4")
    }

    func testRecordVariant5() {
        let record = TrustedDevicesRecord(id: "V5", amount: 109.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TrustedDevices V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.8)
        let record = TrustedDevicesRecord(id: "V6", amount: 112.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TrustedDevices V6")
    }

    func testRecordVariant7() {
        let record = TrustedDevicesRecord(id: "V7", amount: 114.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TrustedDevices V7")
    }

    func testRecordVariant8() {
        let record = TrustedDevicesRecord(id: "V8", amount: 117.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TrustedDevices V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 0.1)
        let record = TrustedDevicesRecord(id: "V9", amount: 119.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "TrustedDevices V9")
    }
}
