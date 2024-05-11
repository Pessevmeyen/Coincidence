//
//  Detail.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation

public extension API {
    enum Detail: Networkable {
        case getCoinDetail(CoinDetailRequest)

        public func request() async -> URLRequest {
            switch self {
            case let .getCoinDetail(request):
                await getRequest(path: "/coin/\(request.id)")
            }
        }
    }
}
