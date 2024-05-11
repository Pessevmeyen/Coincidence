//
//  Home.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation

public extension API {
    enum Home: Networkable {
        case getCoins

        public func request() async -> URLRequest {
            switch self {
            case .getCoins:
                await getRequest(path: "/coins")
            }
        }
    }
}
