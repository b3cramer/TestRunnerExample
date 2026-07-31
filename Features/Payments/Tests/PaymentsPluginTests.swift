import XCTest
@testable import Payments

final class PaymentsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Payments.identifier, "com.example.payments")
    }

    func testServices() {
        XCTAssertEqual(Payments.services.count, 3)
    }

    func testDisplayTitle() {
        let record = PaymentsRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Payments A1")
    }

    func testValidateSucceeds() {
        let record = PaymentsRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = PaymentsRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = PaymentsRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = PaymentsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 5.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = PaymentsRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Payments V1")
    }

    func testRecordVariant2() {
        let record = PaymentsRecord(id: "V2", amount: 102.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Payments V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.3)
        let record = PaymentsRecord(id: "V3", amount: 104.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Payments V3")
    }

    func testRecordVariant4() {
        let record = PaymentsRecord(id: "V4", amount: 107.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Payments V4")
    }

    func testRecordVariant5() {
        let record = PaymentsRecord(id: "V5", amount: 109.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Payments V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.6)
        let record = PaymentsRecord(id: "V6", amount: 112.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Payments V6")
    }

    func testRecordVariant7() {
        let record = PaymentsRecord(id: "V7", amount: 114.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Payments V7")
    }

    func testRecordVariant8() {
        let record = PaymentsRecord(id: "V8", amount: 117.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Payments V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 0.9)
        let record = PaymentsRecord(id: "V9", amount: 119.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Payments V9")
    }

    func testRecordVariant10() {
        let record = PaymentsRecord(id: "V10", amount: 122.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Payments V10")
    }

    func testRecordVariant11() {
        let record = PaymentsRecord(id: "V11", amount: 124.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Payments V11")
    }

    func testRecordVariant12() {
        Thread.sleep(forTimeInterval: 1.2)
        let record = PaymentsRecord(id: "V12", amount: 127.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Payments V12")
    }

    func testRecordVariant13() {
        let record = PaymentsRecord(id: "V13", amount: 129.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Payments V13")
    }
}
