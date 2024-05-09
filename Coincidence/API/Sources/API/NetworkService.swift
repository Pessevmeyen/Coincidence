//
//  NetworkService.swift
//
//
//  Created by Furkan MobBook on 7.05.2024.
//

import Alamofire
import Foundation

public protocol NetworkManagerProtocol {
    static func fetchData<T: Decodable>(
        _ type: T.Type, 
        endpoint: Endpoint,
        method: Alamofire.HTTPMethod,
        completion: @escaping ((Result<T?, Error>) -> Void)
    )
}

public class NetworkingManager: NetworkManagerProtocol {
    public static func fetchData<T: Decodable>(
        _ type: T.Type, 
        endpoint: Endpoint,
        method: Alamofire.HTTPMethod = .get,
        completion: @escaping ((Result<T?, Error>) -> Void)
    ) {
        AF.request(
            API.getURL(with: endpoint.path),
            method: method,
            parameters: nil,
            encoding: JSONEncoding.default,
            headers: HTTPHeaders.default,
            interceptor: nil
        ).response { response in
            print(response.request?.url ?? URL(fileURLWithPath: ""))
            switch response.result {
            case .success:
                do {
                    if let data = response.data {
                        let responseData = try JSONDecoder().decode(T.self, from: data)
                        completion(.success(responseData))
                        makeJSONLogPretty(data: data)
                    }
                } catch {
                    completion(.failure(error))
                    print(error.localizedDescription)
                }
            case let .failure(error):
                print("Error: \(error)")
                completion(.failure(error))
            }
        }
    }
}

public func makeJSONLogPretty(data: Data) {
    do {
        let jsonObject = try JSONSerialization.jsonObject(with: data, options: [])
        let jsonData = try JSONSerialization.data(withJSONObject: jsonObject, options: [.prettyPrinted])
        if let jsonString = String(data: jsonData, encoding: .utf8) {
            print(jsonString)
        } else {
            print("Failed to convert JSON data to string.")
        }
    } catch {
        print("Error parsing JSON:", error.localizedDescription)
    }
}
