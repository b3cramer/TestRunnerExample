//
//  TestRunnerExampleUITests.swift
//  TestRunnerExampleUITests
//
//  Created by Taylor McCorkill on 5/12/26.
//

import XCTest

final class TestRunnerExampleUITests: XCTestCase {

    let app = XCUIApplication()

    override func setUpWithError() throws {
        continueAfterFailure = false
        app.launch()
    }

    @MainActor
    func testAppLaunches() throws {
        XCTAssertTrue(app.wait(for: .runningForeground, timeout: 5))
    }

    @MainActor
    func testMainListExists() throws {
        let list = app.collectionViews["main_list"]
        XCTAssertTrue(list.waitForExistence(timeout: 5))
    }
    
    @MainActor
    func testMainListShowsBoths() throws {
        let greetingsLink = app.buttons["greetings_link"]
        let counterLink = app.buttons["counter_link"]
        XCTAssertTrue(greetingsLink.waitForExistence(timeout: 5))
        XCTAssertTrue(counterLink.waitForExistence(timeout: 5))
    }
}
