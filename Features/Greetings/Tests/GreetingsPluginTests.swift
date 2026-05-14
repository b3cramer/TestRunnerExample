//
//  GreetingsTests.swift
//  TestRunnerExample
//
//  Created by Taylor McCorkill on 5/13/26.
//
import XCTest
@testable import Greetings

final class GreetingsTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Greetings.identifier, "com.example.greeting")
    }
}
