//
//  File.swift
//  
//
//  Created by Furkan Eruçar on 8.05.2024.
//

import API
import Foundation

public struct DetailViewModel {
    public let uuid: String
    public let symbol: String
    public let name: String
    public let price: String
    public let listedAt: Int
    public let change: String
    public let last24HVolume: String
    public let sparkline: [Double]
    public let description: String
    public let highValue: Double
    public let lowValue: Double
    public let rank: Int
    public let icon: String
    public let links: [Link]
    public let hours: [String]
    public let allTimeHighPrice: String
    public let allTimeHighDate: String
    public let color: String

    public init(
        uuid: String,
        symbol: String,
        name: String,
        price: String,
        listedAt: Int,
        change: String,
        last24HVolume: String,
        sparkline: [Double],
        description: String,
        highValue: Double,
        lowValue: Double,
        rank: Int,
        icon: String,
        links: [Link],
        hours: [String],
        allTimeHighPrice: String,
        allTimeHighDate: String,
        color: String
    ) {
        self.uuid = uuid
        self.symbol = symbol
        self.name = name
        self.price = price
        self.listedAt = listedAt
        self.change = change
        self.last24HVolume = last24HVolume
        self.sparkline = sparkline
        self.description = description
        self.highValue = highValue
        self.lowValue = lowValue
        self.rank = rank
        self.icon = icon
        self.links = links
        self.hours = hours
        self.allTimeHighPrice = allTimeHighPrice
        self.allTimeHighDate = allTimeHighDate
        self.color = color
    }
}
