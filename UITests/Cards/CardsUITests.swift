//
//  CardsUITests.swift
//  CardsUITests
//

import XCTest

final class CardsUITests: XCTestCase {

    let app = XCUIApplication()

    override func setUpWithError() throws {
        continueAfterFailure = false
        app.launch()
    }

    /// The app's main list is lazy, so off-screen rows don't exist yet. Swipe slowly (to avoid
    /// momentum overshoot) until the row is hittable — a row that merely exists may sit half
    /// off-screen at the bottom edge where taps miss.
    @MainActor
    private func scrollToRow(_ element: XCUIElement) {
        let list = app.collectionViews["main_list"]
        var attempts = 0
        while (!element.exists || !element.isHittable) && attempts < 60 {
            list.swipeUp(velocity: .slow)
            attempts += 1
        }
    }

    @MainActor
    func testNavigateToCards() throws {
        let link = app.buttons["cards_link"]
        scrollToRow(link)
        XCTAssertTrue(link.waitForExistence(timeout: 10))
        link.tap()
        let title = app.staticTexts["cards_title"]
        XCTAssertTrue(title.waitForExistence(timeout: 10))
    }

    @MainActor
    func testCardsRefreshAddsRecord() throws {
        let link = app.buttons["cards_link"]
        scrollToRow(link)
        XCTAssertTrue(link.waitForExistence(timeout: 10))
        link.tap()
        let button = app.buttons["cards_refresh_button"]
        XCTAssertTrue(button.waitForExistence(timeout: 10))
        button.tap()
        let count = app.staticTexts["cards_count"]
        XCTAssertTrue(count.waitForExistence(timeout: 10))
        XCTAssertEqual(count.label, "1 records")
    }
}
