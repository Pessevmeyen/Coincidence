//
//  Bool.swift
//
//
//  Created by Furkan Eruçar on 11.05.2024.
//

import Foundation

/// An extension providing a computed property for converting an optional boolean value to a non-optional boolean.
public extension Bool? {
    /// Returns the underlying boolean value if it exists, otherwise returns `false`.
    var boolValue: Bool {
        self ?? false
    }
}
