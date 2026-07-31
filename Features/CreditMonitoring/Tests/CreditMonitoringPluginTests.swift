import XCTest
@testable import CreditMonitoring

final class CreditMonitoringTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(CreditMonitoring.identifier, "com.example.creditmonitoring")
    }

    func testServices() {
        XCTAssertEqual(CreditMonitoring.services.count, 3)
    }

    func testDisplayTitle() {
        let record = CreditMonitoringRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "CreditMonitoring A1")
    }

    func testValidateSucceeds() {
        let record = CreditMonitoringRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = CreditMonitoringRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = CreditMonitoringRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = CreditMonitoringRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = CreditMonitoringRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditMonitoring V1")
    }

    func testRecordVariant2() {
        let record = CreditMonitoringRecord(id: "V2", amount: 102.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditMonitoring V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.9)
        let record = CreditMonitoringRecord(id: "V3", amount: 104.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditMonitoring V3")
    }

    func testRecordVariant4() {
        let record = CreditMonitoringRecord(id: "V4", amount: 107.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditMonitoring V4")
    }

    func testRecordVariant5() {
        let record = CreditMonitoringRecord(id: "V5", amount: 109.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditMonitoring V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.2)
        let record = CreditMonitoringRecord(id: "V6", amount: 112.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditMonitoring V6")
    }

    func testRecordVariant7() {
        let record = CreditMonitoringRecord(id: "V7", amount: 114.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditMonitoring V7")
    }

    func testRecordVariant8() {
        let record = CreditMonitoringRecord(id: "V8", amount: 117.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditMonitoring V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 0.5)
        let record = CreditMonitoringRecord(id: "V9", amount: 119.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditMonitoring V9")
    }

    func testRecordVariant10() {
        let record = CreditMonitoringRecord(id: "V10", amount: 122.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditMonitoring V10")
    }

    func testRecordVariant11() {
        let record = CreditMonitoringRecord(id: "V11", amount: 124.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditMonitoring V11")
    }

    func testRecordVariant12() {
        Thread.sleep(forTimeInterval: 0.8)
        let record = CreditMonitoringRecord(id: "V12", amount: 127.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditMonitoring V12")
    }

    func testRecordVariant13() {
        let record = CreditMonitoringRecord(id: "V13", amount: 129.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "CreditMonitoring V13")
    }
}
