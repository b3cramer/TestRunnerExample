import XCTest
@testable import PaperlessSettings

final class PaperlessSettingsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(PaperlessSettings.identifier, "com.example.paperlesssettings")
    }

    func testServices() {
        XCTAssertEqual(PaperlessSettings.services.count, 1)
    }

    func testDisplayTitle() {
        let record = PaperlessSettingsRecord(id: "A1", amount: 5.0, isActive: true)
        XCTAssertEqual(record.displayTitle, "PaperlessSettings A1")
    }

    func testValidateSucceeds() {
        let record = PaperlessSettingsRecord(id: "A1", amount: 1.0, isActive: true)
        XCTAssertTrue(record.validate())
    }

    func testValidateFailsForEmptyId() {
        let record = PaperlessSettingsRecord(id: "", amount: 1.0, isActive: true)
        XCTAssertFalse(record.validate())
    }
}
