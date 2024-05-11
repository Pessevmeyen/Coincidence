//
//  String.swift
//
//
//  Created by Furkan Eruçar on 8.05.2024.
//

import Foundation

/// An extension providing a computed property for converting an optional `String` value to a non-optional `String`.
public extension String? {
    /// Returns the underlying `String` value if it exists, otherwise returns an empty string.
    var stringValue: String {
        self ?? ""
    }
}

/// An extension providing utility methods for formatting `String` values as currency.
public extension String {
    /// Formats the string as currency.
    ///
    /// - Returns: The string formatted as currency, or `nil` if the conversion fails.
    func formatAsCurrency() -> String? {
        guard let doubleValue = Double(self) else { return nil }
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"

        let absoluteValue = abs(doubleValue)
        if absoluteValue >= 10, doubleValue < 100 {
            formatter.minimumFractionDigits = 3
        } else if absoluteValue >= 1, doubleValue < 10 {
            formatter.minimumFractionDigits = 4
        } else if doubleValue >= 0.1, doubleValue < 1 {
            formatter.minimumFractionDigits = 5
        } else if absoluteValue < 0.1 {
            formatter.minimumFractionDigits = 8
        }

        // Format the number
        return formatter.string(from: NSNumber(value: doubleValue))
    }
}
