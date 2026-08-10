import XCTest
@testable import ATMLocator

final class ATMLocatorTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(ATMLocator.identifier, "com.example.atmlocator")
    }

    func testServices() {
        XCTAssertEqual(ATMLocator.services.count, 3)
    }

    func testDisplayTitle() {
        let record = ATMLocatorRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "ATMLocator A1")
    }

    func testValidateSucceeds() {
        let record = ATMLocatorRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = ATMLocatorRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = ATMLocatorRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = ATMLocatorRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 3.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = ATMLocatorRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "ATMLocator V1")
    }

    func testRecordVariant2() {
        let record = ATMLocatorRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "ATMLocator V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.1)
        let record = ATMLocatorRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "ATMLocator V3")
    }

    func testRecordVariant4() {
        let record = ATMLocatorRecord(id: "V4", amount: 8.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "ATMLocator V4")
    }

    func testRecordVariant5() {
        let record = ATMLocatorRecord(id: "V5", amount: 10.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "ATMLocator V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.4)
        let record = ATMLocatorRecord(id: "V6", amount: 13.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "ATMLocator V6")
    }

    func testRecordVariant7() {
        let record = ATMLocatorRecord(id: "V7", amount: 15.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "ATMLocator V7")
    }

    func testRecordVariant8() {
        let record = ATMLocatorRecord(id: "V8", amount: 18.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "ATMLocator V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 0.7)
        let record = ATMLocatorRecord(id: "V9", amount: 20.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "ATMLocator V9")
    }

    func testRecordVariant10() {
        let record = ATMLocatorRecord(id: "V10", amount: 23.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "ATMLocator V10")
    }

    func testRecordVariant11() {
        let record = ATMLocatorRecord(id: "V11", amount: 25.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "ATMLocator V11")
    }
}
