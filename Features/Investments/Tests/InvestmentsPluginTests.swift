import XCTest
@testable import Investments

final class InvestmentsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Investments.identifier, "com.example.investments")
    }

    func testServices() {
        XCTAssertEqual(Investments.services.count, 2)
    }

    func testDisplayTitle() {
        let record = InvestmentsRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Investments A1")
    }

    func testValidateSucceeds() {
        let record = InvestmentsRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = InvestmentsRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = InvestmentsRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = InvestmentsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = InvestmentsRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Investments V1")
    }

    func testRecordVariant2() {
        let record = InvestmentsRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Investments V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.9)
        let record = InvestmentsRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Investments V3")
    }

    func testRecordVariant4() {
        let record = InvestmentsRecord(id: "V4", amount: 8.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Investments V4")
    }

    func testRecordVariant5() {
        let record = InvestmentsRecord(id: "V5", amount: 10.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Investments V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.2)
        let record = InvestmentsRecord(id: "V6", amount: 13.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Investments V6")
    }

    func testRecordVariant7() {
        let record = InvestmentsRecord(id: "V7", amount: 15.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Investments V7")
    }

    func testRecordVariant8() {
        let record = InvestmentsRecord(id: "V8", amount: 18.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Investments V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.5)
        let record = InvestmentsRecord(id: "V9", amount: 20.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Investments V9")
    }

    func testRecordVariant10() {
        let record = InvestmentsRecord(id: "V10", amount: 23.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Investments V10")
    }

    func testRecordVariant11() {
        let record = InvestmentsRecord(id: "V11", amount: 25.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Investments V11")
    }
}
