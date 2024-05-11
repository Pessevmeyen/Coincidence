//
//  DetailViewControllerTests.swift
//  CoincidenceTests
//
//  Created by Furkan MobBook on 11.05.2024.
//

@testable import Coincidence
@testable import API
import XCTest

final class DetailViewControllerTests: XCTestCase {
    var viewController: DetailViewController!
    var router: DetailRouterSpy!
    var worker: DetailWorkerSpy!

    override func setUp() {
        super.setUp()
        router = DetailRouterSpy()
        worker = DetailWorkerSpy()
        viewController = UIApplication.getViewController()
        viewController.loadView()
        viewController.router = router
        let interactor = (viewController.interactor as? DetailInteractor)
        interactor?.worker = worker
    }

    func testViewDidLoad() {
        // Given
        let expectation = expectation(description: "DisplayDetails")
        // When
        viewController.viewDidLoad()
        // Then

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            XCTAssertEqual(self.viewController.title, "BNB")
            XCTAssertTrue(self.router.routeToDetailCalled)
            expectation.fulfill()
        }
        waitForExpectations(timeout: 2.0, handler: nil)
    }
}
