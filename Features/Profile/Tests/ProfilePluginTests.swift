import XCTest
@testable import Profile

final class ProfileTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Profile.identifier, "com.example.profile")
    }

    func testServices() {
        XCTAssertEqual(Profile.services.count, 2)
    }

    func testDisplayTitle() {
        let record = ProfileRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Profile A1")
    }

    func testValidateSucceeds() {
        let record = ProfileRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = ProfileRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = ProfileRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = ProfileRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 3.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = ProfileRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Profile V1")
    }

    func testRecordVariant2() {
        let record = ProfileRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Profile V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.6)
        let record = ProfileRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Profile V3")
    }

    func testRecordVariant4() {
        let record = ProfileRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Profile V4")
    }

    func testRecordVariant5() {
        let record = ProfileRecord(id: "V5", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Profile V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.9)
        let record = ProfileRecord(id: "V6", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Profile V6")
    }

    func testRecordVariant7() {
        let record = ProfileRecord(id: "V7", amount: 24.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Profile V7")
    }

    func testRecordVariant8() {
        let record = ProfileRecord(id: "V8", amount: 27.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Profile V8")
    }
}
