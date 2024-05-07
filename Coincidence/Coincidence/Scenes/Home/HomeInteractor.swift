//
//  HomeInteractor.swift
//  Coincidence
//
//  Created by Furkan MobBook on 7.05.2024.
//

import Foundation

protocol HomeBusinessLogic: AnyObject {
    func fetchUIElements()
}

protocol HomeDataStore: AnyObject {
    
}

final class HomeInteractor: HomeBusinessLogic, HomeDataStore {
    
    var presenter: HomePresentationLogic?
    var worker: HomeWorkingLogic = HomeWorker()
    
    func fetchUIElements() {
        presenter?.presentUIElements()
    }
}
