//
//  ContentType.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation

/// An enumeration representing content types for HTTP requests.
public enum ContentType {
    /// The content type for JSON data.
    case json

    /// The content type for multipart form data.
    case multipartFormData

    /// Returns the string representation of the content type.
    var rawValue: String {
        switch self {
        case .json:
            return "application/json"
        case .multipartFormData:
            return "" // This case doesn't have a predefined value
        }
    }
}
