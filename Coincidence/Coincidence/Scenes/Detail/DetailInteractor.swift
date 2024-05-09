//
//  DetailInteractor.swift
//  Coincidence
//
//  Created by Furkan MobBook on 8.05.2024.
//

import API
import Foundation
import Components

protocol DetailBusinessLogic: AnyObject {
    func fetchCoinDetail()
}

protocol DetailDataStore: AnyObject {
    var id: String? { get set }
}

final class DetailInteractor: DetailBusinessLogic, DetailDataStore {
    
    var presenter: DetailPresentationLogic?
    var worker: DetailWorkingLogic = DetailWorker()

    var id: String?

    func fetchCoinDetail() {
        let request = CoinDetailRequest(
            id: id.stringValue
        )

        worker.getCoinDetail(request: request) { [weak self] result in
            guard let self else { return }
            switch result {
            case let .success(response):
                guard let response else { return }
                presenter?.presentCoinDetail(response: .init(model: response))
            case let .failure(error):
                print(error)
//                presenter?.presentWarning(error.localizedDescription)
            }
        }
    }
}
