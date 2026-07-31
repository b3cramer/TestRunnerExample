import XCTest
@testable import TaskQueue

final class TaskQueueServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(TaskQueueService.identifier, "com.example.taskqueue")
    }

    func testVersion() {
        XCTAssertEqual(TaskQueueService.version, 6)
    }

    func testProcess() {
        XCTAssertEqual(TaskQueueService().process("Request-42"), "tas:24-tseuqeR")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(TaskQueueService().checksum(""), 110)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(TaskQueueConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(TaskQueueConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(TaskQueueService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(TaskQueueService().process("payload-1-taskqueue"), "tas:eueuqksat-1-daolyap")
        XCTAssertEqual(TaskQueueService().checksum("payload-1-taskqueue"), 1979)
    }

    func testProcessVariant2() {
        XCTAssertEqual(TaskQueueService().process("payload-2-taskqueue"), "tas:eueuqksat-2-daolyap")
        XCTAssertEqual(TaskQueueService().checksum("payload-2-taskqueue"), 1980)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.4)
        XCTAssertEqual(TaskQueueService().process("payload-3-taskqueue"), "tas:eueuqksat-3-daolyap")
        XCTAssertEqual(TaskQueueService().checksum("payload-3-taskqueue"), 1981)
    }

    func testProcessVariant4() {
        XCTAssertEqual(TaskQueueService().process("payload-4-taskqueue"), "tas:eueuqksat-4-daolyap")
        XCTAssertEqual(TaskQueueService().checksum("payload-4-taskqueue"), 1982)
    }
}
