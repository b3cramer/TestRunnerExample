import XCTest
@testable import Wallet

final class WalletTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Wallet.identifier, "com.example.wallet")
    }

    func testServices() {
        XCTAssertEqual(Wallet.services.count, 2)
    }

    func testDisplayTitle() {
        let record = WalletRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Wallet A1")
    }

    func testValidateSucceeds() {
        let record = WalletRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = WalletRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = WalletRecord(id: "A1", amount: -1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = WalletRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 2.0000, accuracy: 0.001)
    }

    func testLinkedModules() {
        XCTAssertEqual(Wallet.linkedModules.count, 1)
    }

    func testRecordVariant1() {
        let record = WalletRecord(id: "V1", amount: -0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Wallet V1")
    }

    func testRecordVariant2() {
        let record = WalletRecord(id: "V2", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Wallet V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 2.0)
        let record = WalletRecord(id: "V3", amount: 4.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Wallet V3")
    }

    func testRecordVariant4() {
        let record = WalletRecord(id: "V4", amount: 7.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Wallet V4")
    }

    func testRecordVariant5() {
        let record = WalletRecord(id: "V5", amount: 9.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Wallet V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.3)
        let record = WalletRecord(id: "V6", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Wallet V6")
    }

    func testRecordVariant7() {
        let record = WalletRecord(id: "V7", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Wallet V7")
    }

    func testRecordVariant8() {
        let record = WalletRecord(id: "V8", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Wallet V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 0.6)
        let record = WalletRecord(id: "V9", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Wallet V9")
    }
}
