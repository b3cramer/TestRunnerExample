import XCTest
@testable import Appointments

final class AppointmentsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Appointments.identifier, "com.example.appointments")
    }

    func testServices() {
        XCTAssertEqual(Appointments.services.count, 1)
    }

    func testDisplayTitle() {
        let record = AppointmentsRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Appointments A1")
    }

    func testValidateSucceeds() {
        let record = AppointmentsRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = AppointmentsRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = AppointmentsRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = AppointmentsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 5.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = AppointmentsRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Appointments V1")
    }

    func testRecordVariant2() {
        let record = AppointmentsRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Appointments V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.3)
        let record = AppointmentsRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Appointments V3")
    }

    func testRecordVariant4() {
        let record = AppointmentsRecord(id: "V4", amount: 8.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Appointments V4")
    }

    func testRecordVariant5() {
        let record = AppointmentsRecord(id: "V5", amount: 10.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Appointments V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.6)
        let record = AppointmentsRecord(id: "V6", amount: 13.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Appointments V6")
    }

    func testRecordVariant7() {
        let record = AppointmentsRecord(id: "V7", amount: 15.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Appointments V7")
    }
}
