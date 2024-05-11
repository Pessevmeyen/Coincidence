//
//  MockService.swift
//  CoincidenceTests
//
//  Created by Furkan MobBook on 11.05.2024.
//

import Foundation

class MockService {
    static func readObject<T: Decodable>(from file: String, completion: @escaping (Result<T, Error>) -> Void) {
        if let path = Bundle(for: self).url(forResource: file, withExtension: "json") {
            do {
                let data = try Data(contentsOf: path, options: .alwaysMapped)
                let response = try JSONDecoder().decode(T?.self, from: data)
                if let data = response {
                    completion(.success(data))
                } else {
                    completion(.failure(NSError(domain: "stub decoding error", code: -3, userInfo: nil)))
                }
                return
            } catch {
                completion(.failure(error))
                return
            }
        }
        completion(
            .failure(
                NSError(domain: "Error: The JSON file '\(file).json' does not exist.", code: 400, userInfo: nil)
            )
        )
    }
}
