//
//  GreetingsUITests.swift
//  GreetingsUITests
//
//  Created by Taylor McCorkill on 5/12/26.
//

import XCTest

final class GreetingsUITests: XCTestCase {

    let app = XCUIApplication()

    override func setUpWithError() throws {
        continueAfterFailure = false
        app.launch()
    }

    @MainActor
    func testNavigateToCounter() throws {
        let link = app.buttons["greetings_link"]
        XCTAssertTrue(link.waitForExistence(timeout: 5))
        link.tap()
    }
}
