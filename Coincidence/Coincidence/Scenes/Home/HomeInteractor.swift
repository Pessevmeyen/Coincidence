//
//  HomeInteractor.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import API
import Foundation

protocol HomeBusinessLogic: AnyObject {
    func fetchUIElements()
    func fetchCoinList()
}

protocol HomeDataStore: AnyObject {

}

final class HomeInteractor: HomeBusinessLogic, HomeDataStore {

    var presenter: HomePresentationLogic?
    var worker: HomeWorkingLogic = HomeWorker()

    func fetchUIElements() {
        presenter?.presentUIElements()
    }

    func fetchCoinList() {
        worker.getCoinList { [weak self] result in
            guard let self else { return }
            switch result {
            case let .success(response):
                guard let response else { return }
                presenter?.presentCoinList(response: .init(items: response))
            case let .failure(error):
                print(error.localizedDescription)
            }
        }
    }
}
