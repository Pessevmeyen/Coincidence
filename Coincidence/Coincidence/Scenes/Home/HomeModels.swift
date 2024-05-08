//
//  HomeModels.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import API
import Foundation
import Components

enum Home {
    enum Fetch {
        struct ViewModel {
            let title: String
            let headerTitle: String
        }
    }

    enum Coins {
        struct Response {
            let items: CoinListResponse
        }
        struct ViewModel {
            let items: [CoinViewModel]
        }
    }
}
