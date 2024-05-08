//
//  CoinViewModel.swift
//
//
//  Created by Furkan Eruçar on 7.05.2024.
//

import Foundation

public struct CoinViewModel {
    public let uuid: String
    public let symbol: String
    public let name: String
    public let price: String
    public let listedAt: Int
    public let change: String
    public let Last24HVolume: String
    public let icon: String

    public init(
        uuid: String,
        symbol: String,
        name: String,
        price: String,
        listedAt: Int,
        change: String,
        Last24HVolume: String,
        icon: String
    ) {
        self.uuid = uuid
        self.symbol = symbol
        self.name = name
        self.price = price
        self.listedAt = listedAt
        self.change = change
        self.Last24HVolume = Last24HVolume
        self.icon = icon
    }
}
