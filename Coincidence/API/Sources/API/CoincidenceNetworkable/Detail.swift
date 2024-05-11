//
//  Detail.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation

import Foundation

/// An extension providing network-related functionality for the `API` enum.
public extension API {
    /// An enumeration representing details-related endpoints for the API.
    enum Detail: Networkable {
        /// A case representing the "getCoinDetail" endpoint.
        case getCoinDetail(CoinDetailRequest)

        /// Generates a URLRequest for the specified detail endpoint.
        ///
        /// - Returns: A URLRequest object for the specified detail endpoint.
        public func request() async -> URLRequest {
            switch self {
            case let .getCoinDetail(request):
                // Generate a URLRequest for the "getCoinDetail" endpoint
                return await getRequest(path: "/coin/\(request.id)")
            }
        }
    }
}
