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
    func sortAsPrice(request: Home.SortType.Request)
    func sortAsMarketCap(request: Home.SortType.Request)
    func sortAs24HVolume(request: Home.SortType.Request)
    func sortAsChange(request: Home.SortType.Request)
    func sortAsListedAt(request: Home.SortType.Request)
    func navigateToDetail(request: Home.Navigate.Request)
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
        presenter?.presentSortItems()
    }


    func navigateToDetail(request: Home.Navigate.Request) {
        id = coinListResponse?.coins?[request.index].uuid
        presenter?.presentDetail()
    }
}

extension HomeInteractor {
    func sortAsPrice(request: Home.SortType.Request) {
        var coins = coinListResponse?.coins

        if request.isHigherToLower {
            coins?.sort(by: { (Double($0.price.stringValue) ?? .zero) > (Double($1.price.stringValue) ?? .zero) })
        } else {
            coins?.sort(by: { (Double($0.price.stringValue) ?? .zero) < (Double($1.price.stringValue) ?? .zero) })
        }

        presenter?.presentFilteredCoins(
            response: .init(
                buttonTitle: "Price", 
                coins: coins ?? [],
                isHigherToLower: request.isHigherToLower
            )
        )
    }

    func sortAsMarketCap(request: Home.SortType.Request) {
        var coins = coinListResponse?.coins

        if request.isHigherToLower {
            coins?.sort(by: { $0.marketCap.stringValue > $1.marketCap.stringValue })
        } else {
            coins?.sort(by: { $0.marketCap.stringValue < $1.marketCap.stringValue })
        }

        presenter?.presentFilteredCoins(
            response: .init(
                buttonTitle: "Market Cap",
                coins: coins ?? [],
                isHigherToLower: request.isHigherToLower
            )
        )
    }

    func sortAs24HVolume(request: Home.SortType.Request) {
        var coins = coinListResponse?.coins

        if request.isHigherToLower {
            coins?.sort(
                by: { Double($0.the24HVolume.stringValue) ?? .zero > Double($1.the24HVolume.stringValue) ?? .zero }
            )
        } else {
            coins?.sort(
                by: { Double($0.the24HVolume.stringValue) ?? .zero < Double($1.the24HVolume.stringValue) ?? .zero }
            )
        }

        presenter?.presentFilteredCoins(
            response: .init(
                buttonTitle: "24h Volume",
                coins: coins ?? [],
                isHigherToLower: request.isHigherToLower
            )
        )
    }

    func sortAsChange(request: Home.SortType.Request) {
        var coins = coinListResponse?.coins

        if request.isHigherToLower {
            coins?.sort(by: { $0.change.stringValue > $1.change.stringValue })
        } else {
            coins?.sort(by: { $0.change.stringValue < $1.change.stringValue })
        }

        presenter?.presentFilteredCoins(
            response: .init(
                buttonTitle: "Change",
                coins: coins ?? [],
                isHigherToLower: request.isHigherToLower
            )
        )
    }

    func sortAsListedAt(request: Home.SortType.Request) {
        var coins = coinListResponse?.coins

        if request.isHigherToLower {
            coins?.sort(by: { $0.listedAt.intValue > $1.listedAt.intValue })
        } else {
            coins?.sort(by: { $0.listedAt.intValue < $1.listedAt.intValue })
        }

        presenter?.presentFilteredCoins(
            response: .init(
                buttonTitle: "Listed At",
                coins: coins ?? [],
                isHigherToLower: request.isHigherToLower
            )
        )
    }
}
