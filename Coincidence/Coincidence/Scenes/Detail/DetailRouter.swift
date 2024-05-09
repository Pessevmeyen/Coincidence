//
//  DetailRouter.swift
//  Coincidence
//
//  Created by Furkan MobBook on 8.05.2024.
//

import Foundation

protocol DetailRoutingLogic: AnyObject {
    
}

protocol DetailDataPassing: AnyObject {
    var dataStore: DetailDataStore? { get }
}

final class DetailRouter: DetailRoutingLogic, DetailDataPassing {
    
    weak var viewController: DetailViewController?
    var dataStore: DetailDataStore?
    
}
