//
//  HomeInteractor.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import API
import Foundation

protocol HomeBusinessLogic: AnyObject {
    func fetchUIElements()
    func fetchCoinList()
    func fetchSortItems()
    func sortAsPrice()
    func sortAsMarketCap()
    func sortAs24HVolume()
    func sortAsChange()
    func sortAsListedAt()
}

protocol HomeDataStore: AnyObject {

}

final class HomeInteractor: HomeBusinessLogic, HomeDataStore {
    var presenter: HomePresentationLogic?
    var worker: HomeWorkingLogic = HomeWorker()

    var coinListResponse: CoinListResponse?

    func fetchUIElements() {
        presenter?.presentUIElements()
    }

    func fetchCoinList() {
        worker.getCoinList { [weak self] result in
            guard let self else { return }
            switch result {
            case let .success(response):
                guard let response else { return }
                coinListResponse = response
                presenter?.presentCoinList(response: .init(items: response))
            case let .failure(error):
                print(error.localizedDescription)
            }
        }
    }

    func fetchSortItems() {
        presenter?.presentSortItems()
    }
}

extension HomeInteractor {
    func sortAsPrice() {
        var coins = coinListResponse?.data?.coins
        coins?.sort(by: { (Double($0.price.stringValue) ?? .zero) > (Double($1.price.stringValue) ?? .zero) })
        presenter?.presentFilteredCoins(
            response: .init(
                buttonTitle: "Price", 
                coins: coins ?? []
            )
        )
    }

    func sortAsMarketCap() {
        var coins = coinListResponse?.data?.coins
        coins?.sort(by: { $0.marketCap.stringValue > $1.marketCap.stringValue })
        presenter?.presentFilteredCoins(
            response: .init(
                buttonTitle: "Market Cap",
                coins: coins ?? []
            )
        )
    }

    func sortAs24HVolume() {
        var coins = coinListResponse?.data?.coins
        coins?.sort(by: { Double($0.the24HVolume.stringValue) ?? .zero > Double($1.the24HVolume.stringValue) ?? .zero })
        presenter?.presentFilteredCoins(
            response: .init(
                buttonTitle: "24h Volume",
                coins: coins ?? []
            )
        )
    }

    func sortAsChange() {
        var coins = coinListResponse?.data?.coins
        coins?.sort(by: { $0.change.stringValue > $1.change.stringValue })
        presenter?.presentFilteredCoins(
            response: .init(
                buttonTitle: "Change",
                coins: coins ?? []
            )
        )
    }

    func sortAsListedAt() {
        var coins = coinListResponse?.data?.coins
        coins?.sort(by: { $0.listedAt.intValue > $1.listedAt.intValue })
        presenter?.presentFilteredCoins(
            response: .init(
                buttonTitle: "Listed At",
                coins: coins ?? []
            )
        )
    }
}
