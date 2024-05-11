//
//  DetailInteractor.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 8.05.2024.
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
        Task { @MainActor in
            let request = CoinDetailRequest(id: id.stringValue)

            await worker.getCoinDetail(request: request) { [weak self] result in
                guard let self else { return }
                switch result {
                case let .success(response):
                    guard let response else { return }
                    presenter?.presentCoinDetail(response: .init(model: response))
                    ActivityIndicator.shared.hide()
                case let .failure(error):
                    presenter?.presentWarning(response: .init(message: error.localizedDescription))
                    ActivityIndicator.shared.hide()
                }
            }
        }
    }
}
