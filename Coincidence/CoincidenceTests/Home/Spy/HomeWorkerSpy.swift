//
//  HomeWorkerSpy.swift
//  CoincidenceTests
//
//  Created by Furkan MobBook on 11.05.2024.
//

import XCTest
@testable import API
@testable import Coincidence

final class HomeWorkerSpy: HomeWorkingLogic {
    func getCoinList(_ completion: @escaping ((Result<CoinListResponse?, any Error>) -> Void)) async {
        MockService.readObject(from: "CoinListResponse") { (result: Result<CoinListResponse?, Error>) in
            switch result {
            case let .success(response):
                completion(.success(response))
            case .failure(let failure):
                completion(.failure(failure))
            }
        }
    }
}

