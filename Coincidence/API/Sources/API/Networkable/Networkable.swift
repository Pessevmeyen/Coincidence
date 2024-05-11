//
//  Networkable.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation

/// A protocol representing an entity capable of making network requests.
public protocol Networkable {
    /// Generates a URLRequest object for a network request.
    func request() async -> URLRequest
}

public extension Networkable {
    /// Fetches data from a network request and decodes it into a specified model.
    ///
    /// - Parameters:
    ///   - requestModel: The model type to decode the response data into.
    /// - Returns: A Result enum containing either the decoded model or an error.
    func fetch<T: Decodable>(requestModel model: T.Type) async -> Result<T, Error> {
        do {
            let (data, response) = try await URLSession.shared.data(for: request(), delegate: nil)

            // Check if the response is an HTTPURLResponse
            guard let response = response as? HTTPURLResponse else {
                return .failure(NSError.generic)
            }

            // Handle HTTP status codes
            switch response.statusCode {
            case 400...499:
                return .failure(NSError.generic)

            default:
                // Print response log
                printResponseLog(data: data, url: response.url ?? URL(fileURLWithPath: ""))

                // If the requested model is Data itself, return the raw data
                if model.self is Data.Type {
                    return .success(data as! T)
                }

                // Decode the response data into the specified model
                let decoder = JSONDecoder()
                decoder.dateDecodingStrategy = .iso8601
                let decodingData = try decoder.decode(Response<T>.self, from: data)

                // If decoding is successful, return the decoded data; otherwise, return an error
                if let body = decodingData.data {
                    return .success(body)
                } else {
                    return .failure(NSError.generic)
                }
            }
        } catch {
            // Return a generic error if any exception occurs during the fetch operation
            return .failure(NSError.generic)
        }
    }

    /// Prints the response log for debugging purposes.
    ///
    /// - Parameters:
    ///   - data: The response data.
    ///   - url: The URL of the network request.
    private func printResponseLog(data: Data, url: URL) {
        // Serialize the response data into JSON format for printing
        if let json = try? JSONSerialization.jsonObject(with: data, options:  .mutableContainers),
           let jsonData = try? JSONSerialization.data(withJSONObject: json, options: .prettyPrinted) {
            // Print the request details and response body
            print("---------------------------------")
            print("---------------------------------")
            print("Endpoint: \(url)")
            print("Request Body: \(String(decoding: jsonData, as: UTF8.self))")
            print("---------------------------------")
            print("---------------------------------")
        }
    }
}
