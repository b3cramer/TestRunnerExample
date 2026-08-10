import XCTest
@testable import FeatureRouter

final class FeatureRouterServiceTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(FeatureRouterService.identifier, "com.example.featurerouter")
    }

    func testVersion() {
        XCTAssertEqual(FeatureRouterService.version, 2)
    }

    func testProcess() {
        XCTAssertEqual(FeatureRouterService().process("Request-42"), "fea:24-tseuqeR")
    }

    func testChecksumEmpty() {
        XCTAssertEqual(FeatureRouterService().checksum(""), 890)
    }

    func testDefaultConfigurationIsValid() {
        XCTAssertTrue(FeatureRouterConfiguration().isValid)
    }

    func testZeroTimeoutIsInvalid() {
        XCTAssertFalse(FeatureRouterConfiguration(timeout: 0).isValid)
    }

    func testUpstreamServices() {
        XCTAssertEqual(FeatureRouterService.upstream.count, 2)
    }

    func testProcessVariant1() {
        XCTAssertEqual(FeatureRouterService().process("payload-1-featurerouter"), "fea:retuorerutaef-1-daolyap")
        XCTAssertEqual(FeatureRouterService().checksum("payload-1-featurerouter"), 3196)
    }

    func testProcessVariant2() {
        XCTAssertEqual(FeatureRouterService().process("payload-2-featurerouter"), "fea:retuorerutaef-2-daolyap")
        XCTAssertEqual(FeatureRouterService().checksum("payload-2-featurerouter"), 3197)
    }

    func testProcessVariant3() {
        Thread.sleep(forTimeInterval: 1.4)
        XCTAssertEqual(FeatureRouterService().process("payload-3-featurerouter"), "fea:retuorerutaef-3-daolyap")
        XCTAssertEqual(FeatureRouterService().checksum("payload-3-featurerouter"), 3198)
    }

    func testProcessVariant4() {
        XCTAssertEqual(FeatureRouterService().process("payload-4-featurerouter"), "fea:retuorerutaef-4-daolyap")
        XCTAssertEqual(FeatureRouterService().checksum("payload-4-featurerouter"), 3199)
    }

    func testProcessVariant5() {
        XCTAssertEqual(FeatureRouterService().process("payload-5-featurerouter"), "fea:retuorerutaef-5-daolyap")
        XCTAssertEqual(FeatureRouterService().checksum("payload-5-featurerouter"), 3200)
    }

    func testProcessVariant6() {
        Thread.sleep(forTimeInterval: 1.7)
        XCTAssertEqual(FeatureRouterService().process("payload-6-featurerouter"), "fea:retuorerutaef-6-daolyap")
        XCTAssertEqual(FeatureRouterService().checksum("payload-6-featurerouter"), 3201)
    }

    func testProcessVariant7() {
        XCTAssertEqual(FeatureRouterService().process("payload-7-featurerouter"), "fea:retuorerutaef-7-daolyap")
        XCTAssertEqual(FeatureRouterService().checksum("payload-7-featurerouter"), 3202)
    }

    func testProcessVariant8() {
        XCTAssertEqual(FeatureRouterService().process("payload-8-featurerouter"), "fea:retuorerutaef-8-daolyap")
        XCTAssertEqual(FeatureRouterService().checksum("payload-8-featurerouter"), 3203)
    }

    func testProcessVariant9() {
        Thread.sleep(forTimeInterval: 2.0)
        XCTAssertEqual(FeatureRouterService().process("payload-9-featurerouter"), "fea:retuorerutaef-9-daolyap")
        XCTAssertEqual(FeatureRouterService().checksum("payload-9-featurerouter"), 3204)
    }
}
