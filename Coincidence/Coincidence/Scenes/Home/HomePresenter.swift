//
//  HomePresenter.swift
//  Coincidence
//
//  Created by Furkan MobBook on 7.05.2024.
//

import Foundation

protocol HomePresentationLogic: AnyObject {
    func presentUIElements()
}

final class HomePresenter: HomePresentationLogic {
    
    weak var viewController: HomeDisplayLogic?
    
    func presentUIElements() {
        viewController?.displayUIElements(
            viewModel: .init(
                title: Constants.Home.homeTitle
            )
        )
    }
}
