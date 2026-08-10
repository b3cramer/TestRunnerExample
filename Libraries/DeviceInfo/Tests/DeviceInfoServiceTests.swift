import XCTest
@testable import DeviceInfo

final class DeviceInfoServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(DeviceInfoService.identifier, "com.example.deviceinfo")
    }

    func testVersion() {
        XCTAssertEqual(DeviceInfoService.version, 8)
    }

    func testProcess() {
        XCTAssertEqual(DeviceInfoService().process("Request-42"), "dev:24-tseuqeR")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(DeviceInfoService().checksum(""), 618)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(DeviceInfoConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(DeviceInfoConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(DeviceInfoService.upstream.count, 1)
    }

    func testProcessVariant1() {
        XCTAssertEqual(DeviceInfoService().process("payload-1-deviceinfo"), "dev:ofniecived-1-daolyap")
        XCTAssertEqual(DeviceInfoService().checksum("payload-1-deviceinfo"), 2555)
    }

    func testProcessVariant2() {
        XCTAssertEqual(DeviceInfoService().process("payload-2-deviceinfo"), "dev:ofniecived-2-daolyap")
        XCTAssertEqual(DeviceInfoService().checksum("payload-2-deviceinfo"), 2556)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 0.2)
        XCTAssertEqual(DeviceInfoService().process("payload-3-deviceinfo"), "dev:ofniecived-3-daolyap")
        XCTAssertEqual(DeviceInfoService().checksum("payload-3-deviceinfo"), 2557)
    }

    func testProcessVariant4() {
        XCTAssertEqual(DeviceInfoService().process("payload-4-deviceinfo"), "dev:ofniecived-4-daolyap")
        XCTAssertEqual(DeviceInfoService().checksum("payload-4-deviceinfo"), 2558)
    }

    func testProcessVariant5() {
        XCTAssertEqual(DeviceInfoService().process("payload-5-deviceinfo"), "dev:ofniecived-5-daolyap")
        XCTAssertEqual(DeviceInfoService().checksum("payload-5-deviceinfo"), 2559)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 0.5)
        XCTAssertEqual(DeviceInfoService().process("payload-6-deviceinfo"), "dev:ofniecived-6-daolyap")
        XCTAssertEqual(DeviceInfoService().checksum("payload-6-deviceinfo"), 2560)
    }

    func testProcessVariant7() {
        XCTAssertEqual(DeviceInfoService().process("payload-7-deviceinfo"), "dev:ofniecived-7-daolyap")
        XCTAssertEqual(DeviceInfoService().checksum("payload-7-deviceinfo"), 2561)
    }

    func testProcessVariant8() {
        XCTAssertEqual(DeviceInfoService().process("payload-8-deviceinfo"), "dev:ofniecived-8-daolyap")
        XCTAssertEqual(DeviceInfoService().checksum("payload-8-deviceinfo"), 2562)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 0.8)
        XCTAssertEqual(DeviceInfoService().process("payload-9-deviceinfo"), "dev:ofniecived-9-daolyap")
        XCTAssertEqual(DeviceInfoService().checksum("payload-9-deviceinfo"), 2563)
    }

    func testProcessVariant10() {
        XCTAssertEqual(DeviceInfoService().process("payload-10-deviceinfo"), "dev:ofniecived-01-daolyap")
        XCTAssertEqual(DeviceInfoService().checksum("payload-10-deviceinfo"), 2603)
    }

    func testProcessVariant11() {
        XCTAssertEqual(DeviceInfoService().process("payload-11-deviceinfo"), "dev:ofniecived-11-daolyap")
        XCTAssertEqual(DeviceInfoService().checksum("payload-11-deviceinfo"), 2604)
    }

    func testProcessVariant12() {
        Thread.sleep(forTimeInterval: 1.1)
        XCTAssertEqual(DeviceInfoService().process("payload-12-deviceinfo"), "dev:ofniecived-21-daolyap")
        XCTAssertEqual(DeviceInfoService().checksum("payload-12-deviceinfo"), 2605)
    }
}
