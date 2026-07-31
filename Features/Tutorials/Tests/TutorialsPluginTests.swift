import XCTest
@testable import Tutorials

final class TutorialsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Tutorials.identifier, "com.example.tutorials")
    }

    func testServices() {
        XCTAssertEqual(Tutorials.services.count, 1)
    }

    func testDisplayTitle() {
        let record = TutorialsRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Tutorials A1")
    }

    func testValidateSucceeds() {
        let record = TutorialsRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = TutorialsRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = TutorialsRecord(id: "A1", amount: -1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = TutorialsRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 2.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = TutorialsRecord(id: "V1", amount: -0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Tutorials V1")
    }

    func testRecordVariant2() {
        let record = TutorialsRecord(id: "V2", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Tutorials V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 2.0)
        let record = TutorialsRecord(id: "V3", amount: 4.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Tutorials V3")
    }

    func testRecordVariant4() {
        let record = TutorialsRecord(id: "V4", amount: 7.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Tutorials V4")
    }

    func testRecordVariant5() {
        let record = TutorialsRecord(id: "V5", amount: 9.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Tutorials V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.3)
        let record = TutorialsRecord(id: "V6", amount: 12.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Tutorials V6")
    }

    func testRecordVariant7() {
        let record = TutorialsRecord(id: "V7", amount: 14.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Tutorials V7")
    }

    func testRecordVariant8() {
        let record = TutorialsRecord(id: "V8", amount: 17.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Tutorials V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 0.6)
        let record = TutorialsRecord(id: "V9", amount: 19.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Tutorials V9")
    }

    func testRecordVariant10() {
        let record = TutorialsRecord(id: "V10", amount: 22.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Tutorials V10")
    }
}
