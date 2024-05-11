//
//  NSError.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation

/// An extension providing utility methods for creating generic NSError instances.
public extension NSError {
    /// A generic NSError instance.
    static var generic: Error {
        NSError(domain: "", code: -1, userInfo: [:] )
    }

    /// Creates a generic NSError instance with a custom error message.
    ///
    /// - Parameter message: The localized error message.
    /// - Returns: A generic NSError instance with the specified error message.
    static func genericError(message: String) -> NSError {
        NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: message])
    }
}
