import XCTest
@testable import SpendingAnalysis

final class SpendingAnalysisTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(SpendingAnalysis.identifier, "com.example.spendinganalysis")
    }

    func testServices() {
        XCTAssertEqual(SpendingAnalysis.services.count, 2)
    }

    func testDisplayTitle() {
        let record = SpendingAnalysisRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "SpendingAnalysis A1")
    }

    func testValidateSucceeds() {
        let record = SpendingAnalysisRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = SpendingAnalysisRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = SpendingAnalysisRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = SpendingAnalysisRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 2.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = SpendingAnalysisRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "SpendingAnalysis V1")
    }

    func testRecordVariant2() {
        let record = SpendingAnalysisRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SpendingAnalysis V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.5)
        let record = SpendingAnalysisRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SpendingAnalysis V3")
    }

    func testRecordVariant4() {
        let record = SpendingAnalysisRecord(id: "V4", amount: 8.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SpendingAnalysis V4")
    }

    func testRecordVariant5() {
        let record = SpendingAnalysisRecord(id: "V5", amount: 10.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SpendingAnalysis V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.8)
        let record = SpendingAnalysisRecord(id: "V6", amount: 13.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SpendingAnalysis V6")
    }

    func testRecordVariant7() {
        let record = SpendingAnalysisRecord(id: "V7", amount: 15.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SpendingAnalysis V7")
    }

    func testRecordVariant8() {
        let record = SpendingAnalysisRecord(id: "V8", amount: 18.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SpendingAnalysis V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 1.1)
        let record = SpendingAnalysisRecord(id: "V9", amount: 20.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SpendingAnalysis V9")
    }

    func testRecordVariant10() {
        let record = SpendingAnalysisRecord(id: "V10", amount: 23.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SpendingAnalysis V10")
    }

    func testRecordVariant11() {
        let record = SpendingAnalysisRecord(id: "V11", amount: 25.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "SpendingAnalysis V11")
    }
}
