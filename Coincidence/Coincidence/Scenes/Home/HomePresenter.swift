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
    func presentDetail()
    func presentWarning(response: Home.Warning.Response)
}

final class HomePresenter: HomePresentationLogic {

    weak var viewController: HomeDisplayLogic?

    func presentUIElements() {
        viewController?.displayUIElements(
            viewModel: .init(
                title: Constants.Home.homeTitle,
                headerTitle: Constants.Home.headerTitle,
                initialButtonTitle: Constants.Home.sortTitle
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
                items: items,
                imageName: "line.3.horizontal.decrease.circle"
            )
        )
    }

    func presentSortItems() {
        let menu = createMenu(
            title: Constants.Home.sortTitle,
            actions: [
                setAction(title: "Price (Higher to Lower)") { [weak self] in
                    guard let self else { return }
                    self.viewController?.displaySortAsPrice(viewModel: .init(isHigherToLower: true))
                },
                setAction(title: "Price (Lower to Higher)") { [weak self] in
                    guard let self else { return }
                        self.viewController?.displaySortAsPrice(viewModel: .init(isHigherToLower: false))
                },
                setAction(title: "Market Cap (Higher to Lower)") { [weak self] in
                    guard let self else { return }
                    self.viewController?.displaySortAsMarketCap(viewModel: .init(isHigherToLower: true))
                },
                setAction(title: "Market Cap (Lower to Higher)") { [weak self] in
                    guard let self else { return }
                    self.viewController?.displaySortAsMarketCap(viewModel: .init(isHigherToLower: false))
                },
                setAction(title: "24h Volume (Higher to Lower)") { [weak self] in
                    guard let self else { return }
                    self.viewController?.displaySortAs24HVolume(viewModel: .init(isHigherToLower: true))
                },
                setAction(title: "24h Volume (Lower to Higher)") { [weak self] in
                    guard let self else { return }
                    self.viewController?.displaySortAs24HVolume(viewModel: .init(isHigherToLower: false))
                },
                setAction(title: "Change (Higher to Lower)") { [weak self] in
                    guard let self else { return }
                    self.viewController?.displaySortAsChange(viewModel: .init(isHigherToLower: true))
                },
                setAction(title: "Change (Lower to Higher)") { [weak self] in
                    guard let self else { return }
                    self.viewController?.displaySortAsChange(viewModel: .init(isHigherToLower: false))
                },
                setAction(title: "Listed At (Higher to Lower)") { [weak self] in
                    guard let self else { return }
                    self.viewController?.displaySortAsListedAt(viewModel: .init(isHigherToLower: true))
                },
                setAction(title: "Listed At (Lower to Higher)") { [weak self] in
                    guard let self else { return }
                    self.viewController?.displaySortAsListedAt(viewModel: .init(isHigherToLower: false))
                }
            ]
        )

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

extension HomePresenter {
    private func setAction(title: String, action: @escaping () -> Void) -> (title: String, action: () -> Void) {
        return (title: title, action: action)
    }

    private func createMenu(title: String, actions: [(title: String, action: () -> Void)]) -> UIMenu {
        var menuElements: [UIAction] = []

        for action in actions {
            let menuAction = UIAction(title: action.title, image: nil) { _ in
                action.action()
            }
            menuElements.append(menuAction)
        }

        return UIMenu(title: title, options: .displayInline, children: menuElements)
    }
}
