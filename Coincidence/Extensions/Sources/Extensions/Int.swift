//
//  Int.swift
//
//
//  Created by Furkan Eruçar on 8.05.2024.
//

import Foundation

/// An extension providing a computed property for converting an optional `Int` value to a non-optional `Int`.
public extension Int? {
    /// Returns the underlying `Int` value if it exists, otherwise returns `0`.
    var intValue: Int {
        self ?? .zero
    }
}
