//
//  String.swift
//
//
//  Created by Furkan Eruçar on 8.05.2024.
//

import Foundation

public extension String? {
    var stringValue: String {
        self ?? ""
    }
}

public extension String {
    func formatAsCurrency() -> String? {
        guard let doubleValue = Double(self) else { return nil }
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = "$"

        // Format the number
        return formatter.string(from: NSNumber(value: doubleValue))
    }
}
