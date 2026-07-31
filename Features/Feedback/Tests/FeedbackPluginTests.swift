import XCTest
@testable import Feedback

final class FeedbackTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Feedback.identifier, "com.example.feedback")
    }

    func testServices() {
        XCTAssertEqual(Feedback.services.count, 2)
    }

    func testDisplayTitle() {
        let record = FeedbackRecord(id: "A1", amount: 15.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Feedback A1")
    }

    func testValidateSucceeds() {
        let record = FeedbackRecord(id: "A1", amount: 11.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = FeedbackRecord(id: "", amount: 11.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = FeedbackRecord(id: "A1", amount: 9.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = FeedbackRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 3.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = FeedbackRecord(id: "V1", amount: 9.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Feedback V1")
    }

    func testRecordVariant2() {
        let record = FeedbackRecord(id: "V2", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Feedback V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.6)
        let record = FeedbackRecord(id: "V3", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Feedback V3")
    }

    func testRecordVariant4() {
        let record = FeedbackRecord(id: "V4", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Feedback V4")
    }
}
