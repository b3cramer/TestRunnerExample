import XCTest
@testable import CrashReporting

final class CrashReportingServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(CrashReportingService.identifier, "com.example.crashreporting")
    }

    func testVersion() {
        XCTAssertEqual(CrashReportingService.version, 8)
    }

    func testProcess() {
        XCTAssertEqual(CrashReportingService().process("Request-42"), "cra:request-42")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(CrashReportingService().checksum(""), 505)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(CrashReportingConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(CrashReportingConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(CrashReportingService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(CrashReportingService().process("payload-1-crashreporting"), "cra:payload-1-crashreporting")
        XCTAssertEqual(CrashReportingService().checksum("payload-1-crashreporting"), 2905)
    }

    func testProcessVariant2() {
        XCTAssertEqual(CrashReportingService().process("payload-2-crashreporting"), "cra:payload-2-crashreporting")
        XCTAssertEqual(CrashReportingService().checksum("payload-2-crashreporting"), 2906)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.9)
        XCTAssertEqual(CrashReportingService().process("payload-3-crashreporting"), "cra:payload-3-crashreporting")
        XCTAssertEqual(CrashReportingService().checksum("payload-3-crashreporting"), 2907)
    }

    func testProcessVariant4() {
        XCTAssertEqual(CrashReportingService().process("payload-4-crashreporting"), "cra:payload-4-crashreporting")
        XCTAssertEqual(CrashReportingService().checksum("payload-4-crashreporting"), 2908)
    }

    func testProcessVariant5() {
        XCTAssertEqual(CrashReportingService().process("payload-5-crashreporting"), "cra:payload-5-crashreporting")
        XCTAssertEqual(CrashReportingService().checksum("payload-5-crashreporting"), 2909)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.2)
        XCTAssertEqual(CrashReportingService().process("payload-6-crashreporting"), "cra:payload-6-crashreporting")
        XCTAssertEqual(CrashReportingService().checksum("payload-6-crashreporting"), 2910)
    }

    func testProcessVariant7() {
        XCTAssertEqual(CrashReportingService().process("payload-7-crashreporting"), "cra:payload-7-crashreporting")
        XCTAssertEqual(CrashReportingService().checksum("payload-7-crashreporting"), 2911)
    }

    func testProcessVariant8() {
        XCTAssertEqual(CrashReportingService().process("payload-8-crashreporting"), "cra:payload-8-crashreporting")
        XCTAssertEqual(CrashReportingService().checksum("payload-8-crashreporting"), 2912)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 1.5)
        XCTAssertEqual(CrashReportingService().process("payload-9-crashreporting"), "cra:payload-9-crashreporting")
        XCTAssertEqual(CrashReportingService().checksum("payload-9-crashreporting"), 2913)
    }
}
