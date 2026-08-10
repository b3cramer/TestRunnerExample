import XCTest
@testable import AuditLog

final class AuditLogServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(AuditLogService.identifier, "com.example.auditlog")
    }

    func testVersion() {
        XCTAssertEqual(AuditLogService.version, 6)
    }

    func testProcess() {
        XCTAssertEqual(AuditLogService().process("Request-42"), "aud:request-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(AuditLogService().checksum(""), 765)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(AuditLogConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(AuditLogConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(AuditLogService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(AuditLogService().process("payload-1-auditlog"), "aud:payload-1-auditlog")
        XCTAssertEqual(AuditLogService().checksum("payload-1-auditlog"), 2507)
    }

    func testProcessVariant2() {
        XCTAssertEqual(AuditLogService().process("payload-2-auditlog"), "aud:payload-2-auditlog")
        XCTAssertEqual(AuditLogService().checksum("payload-2-auditlog"), 2508)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.9)
        XCTAssertEqual(AuditLogService().process("payload-3-auditlog"), "aud:payload-3-auditlog")
        XCTAssertEqual(AuditLogService().checksum("payload-3-auditlog"), 2509)
    }

    func testProcessVariant4() {
        XCTAssertEqual(AuditLogService().process("payload-4-auditlog"), "aud:payload-4-auditlog")
        XCTAssertEqual(AuditLogService().checksum("payload-4-auditlog"), 2510)
    }
}
