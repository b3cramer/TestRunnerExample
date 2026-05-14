//
//  CounterTests.swift
//  TestRunnerExample
//
//  Created by Taylor McCorkill on 5/12/26.
//
import XCTest
@testable import Counter

final class CounterTests: XCTestCase {

    func testIdentifier() {
        XCTAssertEqual(Counter.identifier, "com.example.counter")
    }
}
