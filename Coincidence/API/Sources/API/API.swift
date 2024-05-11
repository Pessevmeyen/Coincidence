//
//  API.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation
import Extensions

/// An enumeration representing API-related functionality.
public enum API {
    /// Prepares a URL using the provided path appended to the base URL.
    ///
    /// - Parameter path: The path component to be appended to the base URL.
    /// - Returns: A URL object representing the complete URL.
    static func prepareUrl(withPath path: String) -> URL {
        // Retrieve the base URL from the app's Info.plist file
        guard let baseURL = Bundle.main.infoForKey("BASE_URL") else {
            fatalError("Could not create BaseURL")
        }

        // Combine the base URL and the provided path to create the complete URL
        guard let url = URL(string: "\(baseURL)\(path)") else {
            fatalError("Could not create url")
        }

        return url
    }

    /// Generates header fields for a network request based on the specified content type.
    ///
    /// - Parameter contentType: The content type of the request body.
    /// - Returns: A dictionary containing header fields with the specified content type.
    static func getHeader(contentType: ContentType) -> [String: String] {
        var headers: [String: String] = [:]
        headers["Content-Type"] = contentType.rawValue
        return headers
    }
}
