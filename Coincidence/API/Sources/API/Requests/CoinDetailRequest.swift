//
//  CoinDetailRequest.swift
//
//
//  Created by Furkan MobBook on 9.05.2024.
//

import Foundation

public struct CoinDetailRequest: Decodable {
    public let id: String

    enum CodingKeys: String, CodingKey {
        case id = "uuid"
    }

    public init(id: String) {
        self.id = id
    }
}
