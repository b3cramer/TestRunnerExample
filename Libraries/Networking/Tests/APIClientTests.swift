import XCTest
@testable import Networking

final class APIClientTests: XCTestCase {

    func testBuildRequest() {
        let client = APIClient(baseURL: URL(string: "https://api.example.com")!)
        let request = client.buildRequest(path: "/users")
        XCTAssertEqual(request.url?.absoluteString, "https://api.example.com/users")
    }

    func testResponseSuccess() {
        let response = APIResponse(statusCode: 200, data: nil)
        XCTAssertTrue(response.isSuccess)
    }

    func testResonseFailure() {
        let response = APIResponse(statusCode: 404, data: nil)
        XCTAssertFalse(response.isSuccess)
    }
}