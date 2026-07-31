import XCTest
@testable import Branches

final class BranchesTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Branches.identifier, "com.example.branches")
    }

    func testServices() {
        XCTAssertEqual(Branches.services.count, 1)
    }

    func testDisplayTitle() {
        let record = BranchesRecord(id: "A1", amount: 6.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Branches A1")
    }

    func testValidateSucceeds() {
        let record = BranchesRecord(id: "A1", amount: 2.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = BranchesRecord(id: "", amount: 2.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = BranchesRecord(id: "A1", amount: 0.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = BranchesRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 4.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = BranchesRecord(id: "V1", amount: 0.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Branches V1")
    }

    func testRecordVariant2() {
        let record = BranchesRecord(id: "V2", amount: 3.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Branches V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 1.7)
        let record = BranchesRecord(id: "V3", amount: 5.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Branches V3")
    }

    func testRecordVariant4() {
        let record = BranchesRecord(id: "V4", amount: 8.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Branches V4")
    }

    func testRecordVariant5() {
        let record = BranchesRecord(id: "V5", amount: 10.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Branches V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 2.0)
        let record = BranchesRecord(id: "V6", amount: 13.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Branches V6")
    }

    func testRecordVariant7() {
        let record = BranchesRecord(id: "V7", amount: 15.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Branches V7")
    }
}
