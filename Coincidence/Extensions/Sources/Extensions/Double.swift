//
//  Double.swift
//  
//
//  Created by Furkan MobBook on 9.05.2024.
//

import Foundation

public extension Double? {
    var doubleValue: Double {
        self ?? .zero
    }
}

public extension Double {
    func calculateChange(currentPrice: String, change: String) -> Double {
        if change.contains("-") {
            let currentPrice = Double(currentPrice) ?? .zero
            let change = Double(change) ?? .zero
            return calculateDecreasedAmount(currentPrice: currentPrice, decreaseRate: change)
        } else {
            let currentPrice = Double(currentPrice) ?? .zero
            let change = Double(change) ?? .zero
            return calculateIncreasedAmount(currentPrice: currentPrice, increaseRate: change)
        }
    }

    private func calculateDecreasedAmount(currentPrice: Double, decreaseRate: Double) -> Double {
        let originalPrice = currentPrice / (1 - decreaseRate / 100.0)
        let change = originalPrice - currentPrice
        return change
    }

    private func calculateIncreasedAmount(currentPrice: Double, increaseRate: Double) -> Double {
        let originalPrice = currentPrice / (1 + increaseRate / 100.0)
        let change = currentPrice - originalPrice
        return change
    }
}
