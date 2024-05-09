//
//  DetailWorker.swift
//  Coincidence
//
//  Created by Furkan MobBook on 8.05.2024.
//

import API
import Foundation

protocol DetailWorkingLogic: AnyObject {
    func getCoinDetail(
        request: CoinDetailRequest, _ completion: @escaping ((Result<CoinDetailResponse?, Error>) -> Void)
    )
}

final class DetailWorker: DetailWorkingLogic {
    func getCoinDetail(
        request: CoinDetailRequest, _ completion: @escaping ((Result<CoinDetailResponse?, Error>) -> Void)
    ) {
        NetworkingManager.fetchData(CoinDetailResponse.self, endpoint: .getCoinDetail(request), completion: completion)
    }
}
