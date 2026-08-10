import XCTest
@testable import Onboarding

final class OnboardingTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Onboarding.identifier, "com.example.onboarding")
    }

    func testServices() {
        XCTAssertEqual(Onboarding.services.count, 3)
    }

    func testDisplayTitle() {
        let record = OnboardingRecord(id: "A1", amount: 105.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "Onboarding A1")
    }

    func testValidateSucceeds() {
        let record = OnboardingRecord(id: "A1", amount: 101.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = OnboardingRecord(id: "", amount: 101.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testValidateFailsBelowMinimumAmount() {
        let record = OnboardingRecord(id: "A1", amount: 99.0, isActive: true)
        XCTAssertFalse(record.validate())
    }

    func testFee() {
        let record = OnboardingRecord(id: "A1", amount: 100.0, isActive: true)
        XCTAssertEqual(record.fee(), 5.0000, accuracy: 0.001)
    }

    func testRecordVariant1() {
        let record = OnboardingRecord(id: "V1", amount: 99.5, isActive: false)
        XCTAssertFalse(record.validate())
        XCTAssertEqual(record.displayTitle, "Onboarding V1")
    }

    func testRecordVariant2() {
        let record = OnboardingRecord(id: "V2", amount: 102.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Onboarding V2")
    }

    func testRecordVariant3() {
        Thread.sleep(forTimeInterval: 0.3)
        let record = OnboardingRecord(id: "V3", amount: 104.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Onboarding V3")
    }

    func testRecordVariant4() {
        let record = OnboardingRecord(id: "V4", amount: 107.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Onboarding V4")
    }

    func testRecordVariant5() {
        let record = OnboardingRecord(id: "V5", amount: 109.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Onboarding V5")
    }

    func testRecordVariant6() {
        Thread.sleep(forTimeInterval: 0.6)
        let record = OnboardingRecord(id: "V6", amount: 112.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Onboarding V6")
    }

    func testRecordVariant7() {
        let record = OnboardingRecord(id: "V7", amount: 114.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Onboarding V7")
    }

    func testRecordVariant8() {
        let record = OnboardingRecord(id: "V8", amount: 117.0, isActive: true)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Onboarding V8")
    }

    func testRecordVariant9() {
        Thread.sleep(forTimeInterval: 0.9)
        let record = OnboardingRecord(id: "V9", amount: 119.5, isActive: false)
        XCTAssertTrue(record.validate())
        XCTAssertEqual(record.displayTitle, "Onboarding V9")
    }
}
