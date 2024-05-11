//
//  Response.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation

public struct Response<T: Decodable>: Decodable {
    public var data: T?
}
