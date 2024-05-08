//
//  CoinListResponse.swift
//
//
//  Created by Furkan MobBook on 7.05.2024.
//

import Foundation

public struct CoinListResponse: Codable {
    public let status: String?
    public let data: ResponseData?

    public init(status: String? = nil, data: ResponseData? = nil) {
        self.status = status
        self.data = data
    }

    enum CodingKeys: String, CodingKey {
        case status
        case data
    }
}

// MARK: - DataClass
public struct ResponseData: Codable {
    public let stats: Stats?
    public let coins: [Coin]?
}

// MARK: - Coin
public struct Coin: Codable {
    public let uuid: String?
    public let symbol: String?
    public let name: String?
    public let color: String?
    public let iconURL: String?
    public let marketCap: String?
    public let price: String?
    public let listedAt: Int?
    public let tier: Int?
    public let change: String?
    public let rank: Int?
    public let sparkline: [String?]?
    public let lowVolume: Bool?
    public let coinrankingURL: String?
    public let the24HVolume: String?
    public let btcPrice: String?
    public let contractAddresses: [String]?

    enum CodingKeys: String, CodingKey {
        case uuid
        case symbol
        case name
        case color
        case iconURL = "iconUrl"
        case marketCap
        case price
        case listedAt
        case tier
        case change
        case rank
        case sparkline
        case lowVolume
        case coinrankingURL = "coinrankingUrl"
        case the24HVolume = "24hVolume"
        case btcPrice
        case contractAddresses
    }
}

// MARK: - Stats
public struct Stats: Codable {
    public let total: Int?
    public let totalCoins: Int?
    public let totalMarkets: Int?
    public let totalExchanges: Int?
    public let totalMarketCap: String?
    public let total24HVolume: String?

    enum CodingKeys: String, CodingKey {
        case total
        case totalCoins 
        case totalMarkets
        case totalExchanges
        case totalMarketCap
        case total24HVolume = "total24hVolume"
    }
}
