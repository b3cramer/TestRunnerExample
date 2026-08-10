import XCTest
@testable import DirectDeposit

final class DirectDepositTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(DirectDeposit.identifier, "com.example.directdeposit")
    }

    func testServices() {
        XCTAssertEqual(DirectDeposit.services.count, 1)
    }

    func testDisplayTitle() {
        let record = DirectDepositRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "DirectDeposit A1")
    }

    func testValidateSucceeds() {
        let record = DirectDepositRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = DirectDepositRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = DirectDepositRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = DirectDepositRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 2.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = DirectDepositRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "DirectDeposit V1")
    }

    func testRecordVariant2() {
        let record = DirectDepositRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DirectDeposit V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.5)
        let record = DirectDepositRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DirectDeposit V3")
    }

    func testRecordVariant4() {
        let record = DirectDepositRecord(id: "V4", amount: 8.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DirectDeposit V4")
    }

    func testRecordVariant5() {
        let record = DirectDepositRecord(id: "V5", amount: 10.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DirectDeposit V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.8)
        let record = DirectDepositRecord(id: "V6", amount: 13.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DirectDeposit V6")
    }

    func testRecordVariant7() {
        let record = DirectDepositRecord(id: "V7", amount: 15.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DirectDeposit V7")
    }

    func testRecordVariant8() {
        let record = DirectDepositRecord(id: "V8", amount: 18.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DirectDeposit V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.1)
        let record = DirectDepositRecord(id: "V9", amount: 20.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DirectDeposit V9")
    }

    func testRecordVariant10() {
        let record = DirectDepositRecord(id: "V10", amount: 23.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DirectDeposit V10")
    }

    func testRecordVariant11() {
        let record = DirectDepositRecord(id: "V11", amount: 25.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "DirectDeposit V11")
    }
}
