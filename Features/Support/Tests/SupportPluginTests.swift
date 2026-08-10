import XCTest
@testable import Support

final class SupportTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Support.identifier, "com.example.support")
    }

    func testServices() {
        XCTAssertEqual(Support.services.count, 2)
    }

    func testDisplayTitle() {
        let record = SupportRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Support A1")
    }

    func testValidateSucceeds() {
        let record = SupportRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = SupportRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = SupportRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = SupportRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 1.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = SupportRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Support V1")
    }

    func testRecordVariant2() {
        let record = SupportRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Support V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.4)
        let record = SupportRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Support V3")
    }

    func testRecordVariant4() {
        let record = SupportRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Support V4")
    }

    func testRecordVariant5() {
        let record = SupportRecord(id: "V5", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Support V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 1.7)
        let record = SupportRecord(id: "V6", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Support V6")
    }

    func testRecordVariant7() {
        let record = SupportRecord(id: "V7", amount: 24.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Support V7")
    }

    func testRecordVariant8() {
        let record = SupportRecord(id: "V8", amount: 27.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Support V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 2.0)
        let record = SupportRecord(id: "V9", amount: 29.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Support V9")
    }

    func testRecordVariant10() {
        let record = SupportRecord(id: "V10", amount: 32.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Support V10")
    }

    func testRecordVariant11() {
        let record = SupportRecord(id: "V11", amount: 34.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Support V11")
    }

    func testRecordVariant12() {
        Thread.sleep(forTimeInterval: 0.3)
        let record = SupportRecord(id: "V12", amount: 37.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Support V12")
    }
}
