//
//  Home.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation

/// An extension providing network-related functionality for the `API` enum.
public extension API {
    /// An enumeration representing home-related endpoints for the API.
    enum Home: Networkable {
        /// A case representing the "getCoins" endpoint.
        case getCoins

        /// Generates a URLRequest for the specified home endpoint.
        ///
        /// - Returns: A URLRequest object for the specified home endpoint.
        public func request() async -> URLRequest {
            switch self {
            case .getCoins:
                // Generate a URLRequest for the "getCoins" endpoint
                return await getRequest(path: "/coins")
            }
        }
    }
}
