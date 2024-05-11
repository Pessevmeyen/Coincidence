//
//  URLExtension.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation

/// An extension providing utility methods for working with URL query parameters.
public extension URL {
    /// Creates a new URL by adding the specified query parameters.
    ///
    /// - Parameter parameters: A dictionary containing the query parameters to be added.
    /// - Returns: A new URL object with the specified query parameters added.
    func adding(parameters: [String: String]) -> URL {
        // Check if there are any parameters to add
        guard parameters.count > 0 else { return self }

        var queryItems: [URLQueryItem] = []

        // Iterate over each parameter and create a URLQueryItem
        for parameter in parameters {
            queryItems.append(URLQueryItem(name: parameter.key, value: parameter.value))
        }

        // Add the query items to the URL and return the updated URL
        return adding(queryItems: queryItems)
    }

    /// Creates a new URL by adding the specified query items.
    ///
    /// - Parameter queryItems: An array of URLQueryItem objects to be added to the URL.
    /// - Returns: A new URL object with the specified query items added.
    private func adding(queryItems: [URLQueryItem]) -> URL {
        // Create URLComponents from the current URL string
        guard var urlComponents = URLComponents(string: absoluteString) else {
            fatalError("Could not create URLComponents")
        }

        // Set the query items
        urlComponents.queryItems = queryItems

        // Create a new URL from the updated URLComponents
        guard let url = urlComponents.url else {
            fatalError("Could not create URL")
        }

        // Return the updated URL
        return url
    }
}
