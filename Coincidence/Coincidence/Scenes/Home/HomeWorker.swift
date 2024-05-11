//
//  HomeWorker.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import API
import Foundation

protocol HomeWorkingLogic: AnyObject {
    func getCoinList(_ completion: @escaping ((Result<CoinListResponse?, Error>) -> Void)) async
}

final class HomeWorker: HomeWorkingLogic {
    func getCoinList(_ completion: @escaping ((Result<CoinListResponse?, any Error>) -> Void)) async {
        let result = await API.Home.getCoins.fetch(requestModel: CoinListResponse?.self)
        completion(result)
    }
}
