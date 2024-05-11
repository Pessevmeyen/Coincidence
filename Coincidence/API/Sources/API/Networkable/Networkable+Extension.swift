//
//  Networkable+Extension.swift
//
//
//  Created by Furkan Eruçar on 10.05.2024.
//

import Foundation

extension Networkable {
    func getRequest(
        queryItem: [String: String] = [:],
        path: String,
        httpMethod: RequestMethod = .get
    ) async -> URLRequest {
        var url = API.prepareUrl(withPath: path)
        url.append(
            queryItems: [
                .init(
                    name: "api_key",
                    value: "coinranking3637f9a7d83dc4981212d4704cac5361ee32ad1ec2d8488d"
                )
            ]
        )
        let request = await prepareRequest(
            url: url,
            method: httpMethod,
            contentType: ContentType.json
        )
        return request
    }

    func getRequest<T: Decodable>(
        data: T,
        path: String,
        httpMethod: RequestMethod = .post
    ) async -> URLRequest {
        var url = API.prepareUrl(withPath: path)
        url.append(
            queryItems: [
                .init(
                    name: "api_key",
                    value: "coinranking3637f9a7d83dc4981212d4704cac5361ee32ad1ec2d8488d"
                )
            ]
        )
        let request = await prepareRequest(
            url: url,
            method: httpMethod,
            contentType: ContentType.json
        )
        return request
    }
    ///

    private func prepareRequest(
        url: URL,
        method: RequestMethod,
        contentType: ContentType
    ) async -> URLRequest {
        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        request.allHTTPHeaderFields = API.getHeader(contentType: contentType)
        return request
    }
}
