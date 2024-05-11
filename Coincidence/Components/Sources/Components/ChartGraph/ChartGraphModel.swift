//
//  ChartGraphModel.swift
//
//
//  Created by Furkan Eruçar on 11.05.2024.
//

import Foundation

public struct ChartGraphModel: Identifiable {
    public init(id: String = UUID().uuidString, sparkline: Double, time: Int) {
        self.id = id
        self.sparkline = sparkline
        self.time = time
    }

    public var id = UUID().uuidString
    public let sparkline: Double
    public let time: Int
}
