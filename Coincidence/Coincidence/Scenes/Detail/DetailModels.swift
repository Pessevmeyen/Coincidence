//
//  DetailModels.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 8.05.2024.
//

import API
import Foundation
import Components

enum Detail {
    enum Fetch {
        struct Response {
            let model: CoinDetailResponse
        }

        struct ViewModel {
            let title: String
            let viewModel: DetailViewModel
            let candleData: [ChartGraphModel]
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
