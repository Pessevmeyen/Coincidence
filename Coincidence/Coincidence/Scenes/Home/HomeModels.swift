//
//  HomeModels.swift
//  Coincidence
//
//  Created by Furkan MobBook on 7.05.2024.
//

import Foundation
import Components

enum Home {
    enum Fetch {
        struct ViewModel {
            let title: String
        }
    }

    enum Coins {
        struct Response {
            let title: String
        }
        struct ViewModel {
            let title: [String]
            let model: CoinViewModel
        }
    }
}
