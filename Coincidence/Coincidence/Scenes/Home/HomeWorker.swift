//
//  HomeWorker.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import API
import Foundation

protocol HomeWorkingLogic: AnyObject {
    func getCoinList(_ completion: @escaping ((Result<CoinListResponse?, Error>) -> Void))
}

final class HomeWorker: HomeWorkingLogic {
    func getCoinList(_ completion: @escaping ((Result<CoinListResponse?, Error>) -> Void)) {
        NetworkingManager.fetchData(CoinListResponse.self, endpoint: .fetchCoin, method: .get, completion: completion)
    }
}
