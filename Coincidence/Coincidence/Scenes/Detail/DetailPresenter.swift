//
//  DetailPresenter.swift
//  Coincidence
//
//  Created by Furkan MobBook on 8.05.2024.
//

import Foundation
import Components

protocol DetailPresentationLogic: AnyObject {
    func presentCoinDetail(response: Detail.Fetch.Response)
}

final class DetailPresenter: DetailPresentationLogic {
    
    weak var viewController: DetailDisplayLogic?
    
    func presentCoinDetail(response: Detail.Fetch.Response) {
        let coin = response.model.data?.coin

        let viewModel = DetailViewModel(
            uuid: (coin?.uuid).stringValue,
            symbol: (coin?.symbol).stringValue,
            name: (coin?.name).stringValue,
            price: (coin?.price).stringValue,
            listedAt: (coin?.listedAt).intValue,
            change: (coin?.change).stringValue,
            last24HVolume: (coin?.the24HVolume).stringValue,
            sparkline: coin?.sparkline ?? []
        )

        viewController?.displayUIElements(
            viewModel: .init(
                title: (coin?.symbol).stringValue,
                viewModel: viewModel
            )
        )
    }
}
