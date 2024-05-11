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
    func presentFilteredCoins(response: Home.SortedCoin.Response)
    func presentDetail()
    func presentWarning(response: Home.Warning.Response)
    func presentItems()
}

final class HomePresenter: HomePresentationLogic {

    weak var viewController: HomeDisplayLogic?

    func presentUIElements() {
        viewController?.displayUIElements(
            viewModel: .init(
                title: Constants.Home.homeTitle,
                headerTitle: Constants.Home.headerTitle,
                initialButtonTitle: Constants.Home.sortTitle,
                imageName: "line.3.horizontal.decrease.circle"
            )
        )
    }

    func presentCoinList(response: Home.Coins.Response) {
        let items = response.items.coins?.map {
            let change = ($0.change.stringValue + "%")
            let changeAsAmount = Double().calculateChange(currentPrice: $0.price ?? "", change: $0.change ?? "")
            let detailChange = "\(change) (\(String(changeAsAmount).formatAsCurrency().stringValue))"

            return CoinViewModel(
                uuid: $0.uuid.stringValue,
                symbol: $0.symbol.stringValue,
                name: $0.name.stringValue,
                price: ($0.price?.formatAsCurrency()).stringValue,
                listedAt: $0.listedAt.intValue,
                change: detailChange,
                last24HVolume: $0.the24HVolume.stringValue,
                icon: $0.iconURL.stringValue,
                sparkline: $0.sparkline?.compactMap { Double($0 ?? "") } ?? []
            )
        } ?? [] as [CoinViewModel]

        viewController?.displayCoins(
            viewModel: .init(
                items: items
            )
        )
    }

    func presentItems() {
        let items: [Home.SortItem] = [
            .price(isHigherToLower: true),
            .price(isHigherToLower: false),
            .marketCap(isHigherToLower: true),
            .marketCap(isHigherToLower: false),
            .volume(isHigherToLower: true),
            .volume(isHigherToLower: false),
            .change(isHigherToLower: true),
            .change(isHigherToLower: false),
            .listed(isHigherToLower: true),
            .listed(isHigherToLower: false)
        ]

        var menuActions: [UIAction] = []

        items.forEach { item in
            menuActions.append(.init(title: item.title, handler: { [weak self] _ in
                self?.viewController?.displayItem(viewModel: .init(type: item))

            }))
        }

        let menu = UIMenu(title: Constants.Home.sortTitle, options: .displayInline, children: menuActions)
        viewController?.displaySortItems(viewModel: .init(menu: menu))
    }

    func presentFilteredCoins(response: Home.SortedCoin.Response) {
        let viewModel = response.coins.map {
            let change = ($0.change.stringValue + "%")
            let changeAsAmount = Double().calculateChange(currentPrice: $0.price ?? "", change: $0.change ?? "")
            let detailChange = "\(change) (\(String(changeAsAmount).formatAsCurrency() ?? ""))"

            return CoinViewModel(
                uuid: $0.uuid.stringValue,
                symbol: $0.symbol.stringValue,
                name: $0.name.stringValue,
                price: ($0.price?.formatAsCurrency()).stringValue,
                listedAt: $0.listedAt.intValue,
                change: detailChange,
                last24HVolume: $0.the24HVolume.stringValue,
                icon: $0.iconURL.stringValue,
                sparkline: $0.sparkline?.compactMap { Double($0 ?? "") } ?? []
            )
        }

        viewController?.displayFilteredCoins(
            viewModel: .init(
                buttonTitle: response.buttonTitle, 
                items: viewModel,
                isHigherToLower: response.isHigherToLower,
                imageName: response.isHigherToLower ? "arrowtriangle.down" : "arrowtriangle.up"
            )
        )
    }

    func presentDetail() {
        viewController?.displayDetail()
    }

    func presentWarning(response: Home.Warning.Response) {
        viewController?.displayWarning(errorModel: .init(message: response.message))
    }
}
