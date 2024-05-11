//
//  HomeRouter.swift
//  Coincidence
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import Foundation
import Components
import UIKit

protocol HomeRoutingLogic: AnyObject {
    func routeToDetail()
}

protocol HomeDataPassing: AnyObject {
    var dataStore: HomeDataStore? { get }
}

final class HomeRouter: HomeRoutingLogic, HomeDataPassing {
    
    weak var viewController: HomeViewController?
    var dataStore: HomeDataStore?
    
    func routeToDetail() {
        let controller: DetailViewController = UIApplication.getViewController()
        controller.router?.dataStore?.id = dataStore?.id
        viewController?.navigationController?.pushViewController(controller, animated: true)
    }
}
