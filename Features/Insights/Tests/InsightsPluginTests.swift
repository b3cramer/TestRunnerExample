import XCTest
@testable import Insights

final class InsightsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Insights.identifier, "com.example.insights")
    }

    func testServices() {
        XCTAssertEqual(Insights.services.count, 2)
    }

    func testDisplayTitle() {
        let record = InsightsRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Insights A1")
    }

    func testValidateSucceeds() {
        let record = InsightsRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = InsightsRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = InsightsRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = InsightsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 4.0000, accuracy: 0.001)
    }

    func testLinkedModules() {
        XCTAssertEqual(Insights.linkedModules.count, 1)
    }

    func testRecordVariant1() {
        let record = InsightsRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Insights V1")
    }

    func testRecordVariant2() {
        let record = InsightsRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Insights V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.7)
        let record = InsightsRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Insights V3")
    }

    func testRecordVariant4() {
        let record = InsightsRecord(id: "V4", amount: 8.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Insights V4")
    }

    func testRecordVariant5() {
        let record = InsightsRecord(id: "V5", amount: 10.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Insights V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 2.0)
        let record = InsightsRecord(id: "V6", amount: 13.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Insights V6")
    }

    func testRecordVariant7() {
        let record = InsightsRecord(id: "V7", amount: 15.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Insights V7")
    }

    func testRecordVariant8() {
        let record = InsightsRecord(id: "V8", amount: 18.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Insights V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 0.3)
        let record = InsightsRecord(id: "V9", amount: 20.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Insights V9")
    }

    func testRecordVariant10() {
        let record = InsightsRecord(id: "V10", amount: 23.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Insights V10")
    }
}
