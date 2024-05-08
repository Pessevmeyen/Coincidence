//
//  API.swift
//
//
//  Created by Furkan MobBook on 8.05.2024.
//

import Foundation
import Extensions

public enum API {
    static func getURL(with trail: String) -> URL {
        let baseURL = Bundle.main.infoForKey("BASE_URL")
        let urlString = "\(baseURL ?? "")/\(trail)\(apiKey())"
        guard let url = URL(string: urlString) else { fatalError("Could not initialize URL '\(urlString)'") }
        return url
    }
}

extension API {
    static func apiKey() -> String {
        return "?api_key=coinranking3637f9a7d83dc4981212d4704cac5361ee32ad1ec2d8488d"
    }
}
