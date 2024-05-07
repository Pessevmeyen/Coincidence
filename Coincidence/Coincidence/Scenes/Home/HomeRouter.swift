//
//  HomeRouter.swift
//  Coincidence
//
//  Created by Furkan MobBook on 7.05.2024.
//

import Foundation

protocol HomeRoutingLogic: AnyObject {
    
}

protocol HomeDataPassing: AnyObject {
    var dataStore: HomeDataStore? { get }
}

final class HomeRouter: HomeRoutingLogic, HomeDataPassing {
    
    weak var viewController: HomeViewController?
    var dataStore: HomeDataStore?
    
}
