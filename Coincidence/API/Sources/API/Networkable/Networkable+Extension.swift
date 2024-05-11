//
//  Networkable+Extension.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation

/// An extension of the `Networkable` protocol providing convenience methods for making network requests.
extension Networkable {
    /// Generates a URLRequest object for a GET request with optional query items.
    ///
    /// - Parameters:
    ///   - queryItem: A dictionary containing query parameters to be appended to the URL.
    ///   - path: The endpoint path for the request.
    ///   - httpMethod: The HTTP request method. Default is `.get`.
    /// - Returns: A URLRequest object configured for the GET request.
    func getRequest(
        queryItem: [String: String] = [:],
        path: String,
        httpMethod: RequestMethod = .get
    ) async -> URLRequest {
        var url = API.prepareUrl(withPath: path)
        // Append API key query item to the URL
        url.append(
            queryItems: [
                .init(
                    name: "api_key",
                    value: "coinranking3637f9a7d83dc4981212d4704cac5361ee32ad1ec2d8488d"
                )
            ]
        )
        // Prepare the URLRequest with the configured URL, method, and content type
        let request = await prepareRequest(
            url: url,
            method: httpMethod,
            contentType: ContentType.json
        )
        return request
    }

    /// Generates a URLRequest object for a POST request with the provided data.
    ///
    /// - Parameters:
    ///   - data: The data to be included in the request body.
    ///   - path: The endpoint path for the request.
    ///   - httpMethod: The HTTP request method. Default is `.post`.
    /// - Returns: A URLRequest object configured for the POST request.
    func getRequest<T: Decodable>(
        data: T,
        path: String,
        httpMethod: RequestMethod = .post
    ) async -> URLRequest {
        var url = API.prepareUrl(withPath: path)
        // Append API key query item to the URL
        url.append(
            queryItems: [
                .init(
                    name: "api_key",
                    value: "coinranking3637f9a7d83dc4981212d4704cac5361ee32ad1ec2d8488d"
                )
            ]
        )
        // Prepare the URLRequest with the configured URL, method, and content type
        let request = await prepareRequest(
            url: url,
            method: httpMethod,
            contentType: ContentType.json
        )
        return request
    }

    /// Prepares a URLRequest object with the specified URL, method, and content type.
    ///
    /// - Parameters:
    ///   - url: The URL for the request.
    ///   - method: The HTTP request method.
    ///   - contentType: The content type of the request body.
    /// - Returns: A URLRequest object configured with the provided parameters.
    private func prepareRequest(
        url: URL,
        method: RequestMethod = .get,
        contentType: ContentType
    ) async -> URLRequest {
        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        request.allHTTPHeaderFields = API.getHeader(contentType: contentType)
        return request
    }
}
