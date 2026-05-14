//
//  CounterUITests.swift
//  CounterUITests
//
//  Created by Taylor McCorkill on 5/12/26.
//

import XCTest

final class CounterUITests: XCTestCase {

    let app = XCUIApplication()

    override func setUpWithError() throws {
        continueAfterFailure = false
        app.launch()
    }

    @MainActor
    func testNavigateToCounter() throws {
        let link = app.buttons["counter_link"]
        XCTAssertTrue(link.waitForExistence(timeout: 5))
        link.tap()
    }
}
