//
//  ActivityIndicatorTests.swift
//
//
//  Created by Furkan Eruçar on 11.05.2024.
//

import XCTest
@testable import Components

class ActivityIndicatorTests: XCTestCase {

    var sut: ActivityIndicator!

    override func setUp() {
        super.setUp()
        sut = ActivityIndicator.shared
    }

    override func tearDown() {
        sut = nil
        super.tearDown()
    }

    func testShowActivityIndicator() {
        // Given
        let mockView = UIView()
        let expectation = expectation(description: "ActivityIndicatorShow")
        // When
        sut.show(view: mockView)
        // Then
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            XCTAssertTrue(self.sut.isShowing)
            XCTAssertEqual(mockView.subviews.count, 1)
            expectation.fulfill()
        }
        waitForExpectations(timeout: 2.0, handler: nil)
    }

    func testHideActivityIndicator() {
        // Given
        let mockView = UIView()
        sut.show(view: mockView)
        // When
        sut.hide()
        // Then
        XCTAssertFalse(sut.isShowing)
        XCTAssertEqual(mockView.subviews.count, 0)
    }
}
