//
//  DesignTokensTests.swift
//  TestRunnerExample
//
//  Created by Taylor McCorkill on 5/12/26.
//
import XCTest
@testable import DesignKit

final class DesignTokensTests: XCTestCase {
    
    func testCornerRadius() {
        XCTAssertEqual(DesignTokens.cornerRadius, 12)
    }
    
    func testPadding() {
        XCTAssertEqual(DesignTokens.padding, 16)
    }
}
