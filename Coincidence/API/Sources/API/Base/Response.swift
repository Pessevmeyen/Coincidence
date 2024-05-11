//
//  Response.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation

/// A generic struct representing a response from a network request.
///
/// This struct is generic over a type `T` that conforms to the `Decodable` protocol.
public struct Response<T: Decodable>: Decodable {
    /// The data received in the response, decoded into the specified type `T`.
    public var data: T?
}
