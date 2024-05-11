//
//  HomeRouterSpy.swift
//  CoincidenceTests
//
//  Created by Furkan MobBook on 11.05.2024.
//

import XCTest
@testable import Coincidence

final class HomeRouterSpy: HomeRoutingLogic, HomeDataPassing {
    var dataStore: HomeDataStore?

    var routeToDetailCalled = false
    func routeToDetail() {
        routeToDetailCalled = true
    }
}
