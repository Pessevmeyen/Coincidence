//
//  DetailWorkerSpy.swift
//  CoincidenceTests
//
//  Created by Furkan MobBook on 11.05.2024.
//

import XCTest
@testable import API
@testable import Coincidence

final class DetailWorkerSpy: DetailWorkingLogic {
    func getCoinDetail(
        request: CoinDetailRequest, _ completion: @escaping ((Result<CoinDetailResponse?, any Error>) -> Void)
    ) async {
        MockService.readObject(from: "CoinDetailResponse") { (result: Result<CoinDetailResponse?, Error>) in
            switch result {
            case let .success(response):
                completion(.success(response))
            case .failure(let failure):
                completion(.failure(failure))
            }
        }
    }
}
