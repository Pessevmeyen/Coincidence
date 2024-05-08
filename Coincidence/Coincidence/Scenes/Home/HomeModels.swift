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

    enum SortedCoin {
        struct Response {
            let buttonTitle: String
            let coins: [Coin]
        }
        struct ViewModel {
            let buttonTitle: String
            let items: [CoinViewModel]
        }
    }
}
