import XCTest
@testable import Surveys

final class SurveysTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Surveys.identifier, "com.example.surveys")
    }

    func testServices() {
        XCTAssertEqual(Surveys.services.count, 2)
    }

    func testDisplayTitle() {
        let record = SurveysRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Surveys A1")
    }

    func testValidateSucceeds() {
        let record = SurveysRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = SurveysRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = SurveysRecord(id: "A1", amount: -1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = SurveysRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 4.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = SurveysRecord(id: "V1", amount: -0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Surveys V1")
    }

    func testRecordVariant2() {
        let record = SurveysRecord(id: "V2", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Surveys V2")
    }
}
