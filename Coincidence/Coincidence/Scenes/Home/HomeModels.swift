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
            let isHigherToLower: Bool
        }

        struct ViewModel {
            let isHigherToLower: Bool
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
}
