//
//  DetailWorker.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 8.05.2024.
//

import API
import Foundation

protocol DetailWorkingLogic: AnyObject {
    func getCoinDetail(
        request: CoinDetailRequest, _ completion: @escaping ((Result<CoinDetailResponse?, Error>) -> Void)
    ) async
}

final class DetailWorker: DetailWorkingLogic {
    func getCoinDetail(
        request: CoinDetailRequest, _ completion: @escaping ((Result<CoinDetailResponse?, any Error>) -> Void)
    ) async {
        let result = await API.Detail.getCoinDetail(request).fetch(requestModel: CoinDetailResponse?.self)
        completion(result)
    }
}
