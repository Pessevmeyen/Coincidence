//
//  HomeInteractor.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import API
import Foundation
import Components

protocol HomeBusinessLogic: AnyObject {
    func fetchUIElements()
    func fetchCoinList()
    func fetchSortItems()
    func navigateToDetail(request: Home.Navigate.Request)
    func sortItems(request: Home.SortType.Request)
}

protocol HomeDataStore: AnyObject {
    var id: String? { get set }
}

final class HomeInteractor: HomeBusinessLogic, HomeDataStore {
    var presenter: HomePresentationLogic?
    var worker: HomeWorkingLogic = HomeWorker()

    var coinListResponse: CoinListResponse?
    var id: String?

    func fetchUIElements() {
        presenter?.presentUIElements()
    }

    func fetchCoinList() {
        Task { @MainActor in
            ActivityIndicator.shared.show()
            await worker.getCoinList { [weak self] result in
                guard let self else { return }
                switch result {
                case let .success(response):
                    guard let response else { return }
                    coinListResponse = response
                    presenter?.presentCoinList(response: .init(items: response))
                    ActivityIndicator.shared.hide()
                case let .failure(error):
                    presenter?.presentWarning(response: .init(message: error.localizedDescription))
                    ActivityIndicator.shared.hide()
                }
            }
        }
    }

    func fetchSortItems() {
        presenter?.presentItems()
    }

    func navigateToDetail(request: Home.Navigate.Request) {
        id = coinListResponse?.coins?[request.index].uuid
        presenter?.presentDetail()
    }

    func sortItems(request: Home.SortType.Request) {
        var isHighToLow: Bool?
        let buttonTitle = request.type.buttonTitle

        switch request.type {
        case .price(let isHigherToLower):
            isHighToLow = isHigherToLower
            coinListResponse?.coins?.sort(by: {
                isHigherToLower ? Double($0.price.stringValue).doubleValue > Double($1.price.stringValue).doubleValue : 
                Double($0.price.stringValue).doubleValue < Double($1.price.stringValue).doubleValue
            })
        case .marketCap(let isHigherToLower):
            isHighToLow = isHigherToLower
            coinListResponse?.coins?.sort(by: {
                isHigherToLower ? Double($0.marketCap.stringValue).doubleValue > Double($1.marketCap.stringValue).doubleValue : 
                Double($0.marketCap.stringValue).doubleValue < Double($1.marketCap.stringValue).doubleValue
            })
        case .volume(let isHigherToLower):
            isHighToLow = isHigherToLower
            coinListResponse?.coins?.sort(by: {
                isHigherToLower ? Double($0.the24HVolume.stringValue).doubleValue > Double($1.the24HVolume.stringValue).doubleValue : 
                Double($0.the24HVolume.stringValue).doubleValue < Double($1.the24HVolume.stringValue).doubleValue
            })
        case .change(let isHigherToLower):
            isHighToLow = isHigherToLower
            coinListResponse?.coins?.sort(by: {
                isHigherToLower ? Double($0.change.stringValue).doubleValue > Double($1.change.stringValue).doubleValue : 
                Double($0.change.stringValue).doubleValue < Double($1.change.stringValue).doubleValue
            })
        case .listed(let isHigherToLower):
            isHighToLow = isHigherToLower
            coinListResponse?.coins?.sort(by: {
                isHigherToLower ? $0.listedAt.intValue > $1.listedAt.intValue : 
                $0.listedAt.intValue < $1.listedAt.intValue
            })
        }

        presenter?.presentFilteredCoins(
            response: .init(
                buttonTitle: buttonTitle,
                coins: coinListResponse?.coins ?? [],
                isHigherToLower: isHighToLow.boolValue
            )
        )
    }
}
