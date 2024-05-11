//
//  HomeViewControllerTests.swift
//  CoincidenceTests
//
//  Created by Furkan MobBook on 11.05.2024.
//

@testable import Coincidence
@testable import API
import XCTest

final class HomeViewControllerTests: XCTestCase {
    var viewController: HomeViewController!
    var router: HomeRouterSpy!
    var worker: HomeWorkerSpy!

    override func setUp() {
        super.setUp()
        router = HomeRouterSpy()
        worker = HomeWorkerSpy()
        viewController = UIApplication.getViewController()
        viewController.loadView()
        viewController.router = router
        let interactor = (viewController.interactor as? HomeInteractor)
        interactor?.worker = worker
    }

    func testViewDidLoad() {
        // Given
        let expectation = expectation(description: "DisplayCoins")
        // When
        viewController.viewDidLoad()
        // Then
        XCTAssertEqual(viewController.title, "Home")
        XCTAssertEqual(viewController.headerTitle.text, "Ranking List")
        XCTAssertEqual(viewController.sortingButton.layer.cornerRadius, viewController.sortingButton.frame.height / 2)
        XCTAssertTrue(viewController.sortingButton.showsMenuAsPrimaryAction)

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            XCTAssertEqual(self.viewController.viewModel?.imageName, "line.3.horizontal.decrease.circle")
            XCTAssertFalse(self.viewController.refreshControl.isRefreshing)
            XCTAssertEqual(self.viewController.tableView.numberOfRows(inSection: 0), 0)
            expectation.fulfill()
        }
        waitForExpectations(timeout: 2.0, handler: nil)
    }

    func testDidSelect() {
        // When
        viewController.tableView(viewController.tableView, didSelectRowAt: IndexPath(row: 0, section: 0))
        // Then
        XCTAssertTrue(router.routeToDetailCalled)
    }
}
