//
//  DetailModels.swift
//  Coincidence
//
//  Created by Furkan MobBook on 8.05.2024.
//

import API
import Foundation
import Components

// swiftlint:disable nesting
enum Detail {
    enum Fetch {
        struct Response {
            let model: CoinDetailResponse
        }

        struct ViewModel {
            let title: String
            let viewModel: DetailViewModel
        }
    }
}
// swiftlint:enable nesting
