//
//  Endpoint.swift
//
//
//  Created by Furkan MobBook on 8.05.2024.
//

import Alamofire
import Foundation

public protocol EndpointProtocol {
    var path: String { get }
}

public enum HTTPMethod: String {
    case get = "GET"
}

public enum Endpoint {
    case fetchCoin
}

extension Endpoint: EndpointProtocol {
    public var path: String {
        switch self {
        case .fetchCoin:
            return "coins"
        }
    }
}
