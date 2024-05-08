//
//  HomePresenter.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import Components
import Foundation

protocol HomePresentationLogic: AnyObject {
    func presentUIElements()
    func presentCoinList(response: Home.Coins.Response)
}

final class HomePresenter: HomePresentationLogic {

    weak var viewController: HomeDisplayLogic?

    func presentUIElements() {
        viewController?.displayUIElements(
            viewModel: .init(
                title: Constants.Home.homeTitle,
                headerTitle: "Ranking List"
            )
        )
    }

    func presentCoinList(response: Home.Coins.Response) {
        let items = response.items.data?.coins?.map {
            CoinViewModel(
                uuid: $0.uuid.stringValue,
                symbol: $0.symbol.stringValue,
                name: $0.name.stringValue,
                price: formatAsCurrency($0.price.stringValue).stringValue,
                listedAt: $0.listedAt.intValue,
                change: ($0.change.stringValue + "%"),
                Last24HVolume: $0.the24HVolume.stringValue,
                icon: $0.iconURL.stringValue
            )
        } ?? []

        viewController?.displayCoins(
            viewModel: .init(
                items: items
            )
        )
    }

    func formatAsCurrency(_ value: String) -> String? {
        guard let doubleValue = Double(value) else { return nil }
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"

        // Format the number
        return formatter.string(from: NSNumber(value: doubleValue))
    }
}
