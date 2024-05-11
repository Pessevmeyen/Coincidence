//
//  Double.swift
//  
//
//  Created by Furkan Eruçar on 9.05.2024.
//

import Foundation

/// An extension providing a computed property for converting an optional `Double` value to a non-optional `Double`.
public extension Double? {
    /// Returns the underlying `Double` value if it exists, otherwise returns `0.0`.
    var doubleValue: Double {
        self ?? .zero
    }
}

/// An extension providing utility methods for working with `Double` values.
public extension Double {
    /// Calculates the change in price based on the current price and the change rate.
    ///
    /// - Parameters:
    ///   - currentPrice: The current price as a string.
    ///   - change: The change rate as a string.
    /// - Returns: The calculated change in price.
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
