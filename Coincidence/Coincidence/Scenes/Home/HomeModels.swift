//
//  HomeModels.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import API
import Foundation
import Components
import UIKit

enum Home {
    enum Fetch {
        struct ViewModel {
            let title: String
            let headerTitle: String
            let initialButtonTitle: String
        }
    }

    enum Coins {
        struct Response {
            let items: CoinListResponse
        }

        struct ViewModel {
            var items: [CoinViewModel]
            let imageName: String
        }
    }

    enum SortItems {
        struct Response {
            let items: CoinListResponse
        }

        struct ViewModel {
            let menu: UIMenu
        }
    }

    enum SortType {
        struct Request {
            let type: SortItem
        }

        struct ViewModel {
            let type: SortItem
        }
    }

    enum SortedCoin {
        struct Response {
            let buttonTitle: String
            let coins: [Coin]
            let isHigherToLower: Bool
        }

        struct ViewModel {
            let buttonTitle: String
            let items: [CoinViewModel]
            let isHigherToLower: Bool
            let imageName: String
        }
    }

    enum Navigate {
        struct Request {
            let index: Int
        }
    }

    enum Warning {
        struct Response {
            let message: String
        }

        struct ViewModel {
            let message: String
        }
    }

    enum SortItem {
        case price(isHigherToLower: Bool)
        case marketCap(isHigherToLower: Bool)
        case volume(isHigherToLower: Bool)
        case change(isHigherToLower: Bool)
        case listed(isHigherToLower: Bool)

        var title: String {
            switch self {
            case .price(let isHigherToLower):
                return isHigherToLower ? "Price (Higher to Lower)" : "Price (Lower to Higher)"
            case .marketCap(let isHigherToLower):
                return isHigherToLower ? "Market Cap (Higher to Lower)" : "Market Cap (Lower to Higher)"
            case .volume(let isHigherToLower):
                return isHigherToLower ? "24h Volume (Higher to Lower)" : "24h Volume (Lower to Higher)"
            case .change(let isHigherToLower):
                return isHigherToLower ? "Change (Higher to Lower)" : "Change (Lower to Higher)"
            case .listed(let isHigherToLower):
                return isHigherToLower ? "Listed At (Newest to Oldest)" : "Listed At (Oldest to Newest)"
            }
        }

        var buttonTitle: String {
            switch self {
            case .price:
                return "Price"
            case .marketCap:
                return "Market Cap"
            case .volume:
                return "24h Volume"
            case .change:
                return "Change"
            case .listed:
                return "Listed At"
            }
        }
    }
}
