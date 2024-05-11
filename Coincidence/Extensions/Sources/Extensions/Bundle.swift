//
//  Bundle.swift
//
//
//  Created by Furkan Eruçar on 8.05.2024.
//

import Foundation

/// An extension providing utility methods for accessing information from the application's bundle.
public extension Bundle {
    /// Returns the value associated with the specified key in the app's Info.plist file.
    ///
    /// - Parameter key: The key for which to return the corresponding value.
    /// - Returns: The value associated with the specified key, or `nil` if the key does not exist or the associated value is not a string.
    func infoForKey(_ key: String) -> String? {
        // Retrieve the value associated with the specified key from the app's Info.plist file
        if let value = infoDictionary?[key] as? String {
            // Remove any escape characters from the value and return it
            return value.replacingOccurrences(of: "\\", with: "")
        }
        // Return nil if the key does not exist or the associated value is not a string
        return nil
    }
}
