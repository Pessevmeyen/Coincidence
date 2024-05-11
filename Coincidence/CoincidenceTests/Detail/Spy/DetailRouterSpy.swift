//
//  DetailRouterSpy.swift
//  CoincidenceTests
//
//  Created by Furkan MobBook on 11.05.2024.
//

import XCTest
@testable import Coincidence
@testable import Components

final class DetailRouterSpy: DetailRoutingLogic, DetailDataPassing {
    var dataStore: DetailDataStore?

    var routeToDetailCalled = false
    func routeToDetail(_ viewModel: DetailViewModel, candleData: [ChartGraphModel]) {
        routeToDetailCalled = true
    }
}
