//
//  HomePresenter.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import Components
import Foundation
import UIKit

protocol HomePresentationLogic: AnyObject {
    func presentUIElements()
    func presentCoinList(response: Home.Coins.Response)
    func presentSortItems()
    func presentFilteredCoins(response: Home.SortedCoin.Response)
}

final class HomePresenter: HomePresentationLogic {

    weak var viewController: HomeDisplayLogic?

    func presentUIElements() {
        viewController?.displayUIElements(
            viewModel: .init(
                title: Constants.Home.homeTitle,
                headerTitle: "Ranking List",
                initialButtonTitle: "Sort"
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

    func presentSortItems() {
        var children: [UIMenuElement] = []
        let priceItem = UIAction(title: "Price", image: nil) { [weak self] _ in
            guard let self else { return }
            viewController?.displaySortAsPrice()
        }

        let marketCapItem = UIAction(title: "Market Cap", image: nil) { [weak self] action in
            guard let self else { return }
            viewController?.displaySortAsMarketCap()
        }

        let the24HVolumeItem = UIAction(title: "24h Volume", image: nil) { [weak self] action in
            guard let self else { return }
            viewController?.displaySortAs24HVolume()
        }

        let changeItem = UIAction(title: "Change", image: nil) { [weak self] action in
            guard let self else { return }
            viewController?.displaySortAsChange()
        }

        let listedAtItem = UIAction(title: "Listed At", image: nil) { [weak self] action in
            guard let self else { return }
            viewController?.displaySortAsListedAt()
        }

        children.append(priceItem)
        children.append(marketCapItem)
        children.append(the24HVolumeItem)
        children.append(changeItem)
        children.append(listedAtItem)

        let menu = UIMenu(
           title: "Sort",
           options: .displayInline,
           children: children
        )

        viewController?.displaySortItems(viewModel: .init(menu: menu))
    }

    func presentFilteredCoins(response: Home.SortedCoin.Response) {
        let viewModel = response.coins.map {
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
        }

        viewController?.displayFilteredCoins(
            viewModel: .init(
                buttonTitle: response.buttonTitle, 
                items: viewModel
            )
        )
    }
}
