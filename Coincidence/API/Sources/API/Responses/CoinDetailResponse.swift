//
//  CoinDetailResponse.swift
//
//
//  Created by Furkan MobBook on 9.05.2024.
//

import Foundation

public struct CoinDetailResponse: Codable {
    public let status: String?
    public let data: DataClass?

    public init(status: String? = nil, data: DataClass? = nil) {
        self.status = status
        self.data = data
    }

    enum CodingKeys: String, CodingKey {
        case status
        case data
    }
}

public struct DataClass: Codable {
    public let coin: CoinDetail?

    enum CodingKeys: String, CodingKey {
        case coin
    }
}

public struct CoinDetail: Codable {
    public let uuid: String?
    public let symbol: String?
    public let name: String?
    public let description: String?
    public let color: String?
    public let iconURL: String?
    public let websiteURL: String?
    public let links: [Link]?
    public let supply: Supply?
    public let numberOfMarkets: Int?
    public let numberOfExchanges: Int?
    public let the24HVolume: String?
    public let marketCap: String?
    public let fullyDilutedMarketCap: String?
    public let price: String?
    public let btcPrice: String?
    public let priceAt: Int?
    public let change: String?
    public let rank: Int?
    public let sparkline: [String?]?
    public let allTimeHigh: AllTimeHigh?
    public let coinrankingURL: String?
    public let tier: Int?
    public let lowVolume: Bool?
    public let listedAt: Int?
    public let hasContent: Bool?
    public let notices: String?
    public let contractAddresses: [String?]?
    public let tags: [String]?

    enum CodingKeys: String, CodingKey {
        case uuid
        case symbol
        case name
        case description
        case color
        case iconURL = "iconUrl"
        case websiteURL = "websiteUrl"
        case links
        case supply
        case numberOfMarkets
        case numberOfExchanges
        case the24HVolume = "24hVolume"
        case marketCap
        case fullyDilutedMarketCap
        case price
        case btcPrice
        case priceAt
        case change
        case rank
        case sparkline
        case allTimeHigh
        case coinrankingURL = "coinrankingUrl"
        case tier
        case lowVolume
        case listedAt
        case hasContent
        case notices
        case contractAddresses
        case tags
    }
}

// MARK: - AllTimeHigh
public struct AllTimeHigh: Codable {
    public let price: String?
    public let timestamp: Int?
}

// MARK: - Link
public struct Link: Codable {
    public let name: String?
    public let type: String?
    public let url: String?
}

// MARK: - Supply
public struct Supply: Codable {
    public let confirmed: Bool?
    public let supplyAt: Int?
    public let max: String?
    public let total: String?
    public let circulating: String?
}
