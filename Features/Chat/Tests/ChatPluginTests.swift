import XCTest
@testable import Chat

final class ChatTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Chat.identifier, "com.example.chat")
    }

    func testServices() {
        XCTAssertEqual(Chat.services.count, 2)
    }

    func testDisplayTitle() {
        let record = ChatRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Chat A1")
    }

    func testValidateSucceeds() {
        let record = ChatRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = ChatRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = ChatRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = ChatRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 2.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = ChatRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Chat V1")
    }

    func testRecordVariant2() {
        let record = ChatRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Chat V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.5)
        let record = ChatRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Chat V3")
    }

    func testRecordVariant4() {
        let record = ChatRecord(id: "V4", amount: 8.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Chat V4")
    }

    func testRecordVariant5() {
        let record = ChatRecord(id: "V5", amount: 10.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Chat V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.8)
        let record = ChatRecord(id: "V6", amount: 13.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Chat V6")
    }

    func testRecordVariant7() {
        let record = ChatRecord(id: "V7", amount: 15.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Chat V7")
    }

    func testRecordVariant8() {
        let record = ChatRecord(id: "V8", amount: 18.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Chat V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.1)
        let record = ChatRecord(id: "V9", amount: 20.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Chat V9")
    }

    func testRecordVariant10() {
        let record = ChatRecord(id: "V10", amount: 23.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Chat V10")
    }

    func testRecordVariant11() {
        let record = ChatRecord(id: "V11", amount: 25.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Chat V11")
    }
}
