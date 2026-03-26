//
//  Networkable.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 3.01.2026.
//

import Foundation

protocol Networkable {
    var decoder: JSONDecoder { get }
    var encoder: JSONEncoder { get }

    var urlSession: URLSession { get }
    func securedSession(withToken token: String) -> URLSession

    func handleDataTask<T: NetworkResponse>(_ session: URLSession, from url: URL) async throws -> (response: T?, statusCode: Int?)
    func handleDataTask<T: NetworkResponse>(_ session: URLSession, for urlRequest: URLRequest) async throws -> (response: T?, statusCode: Int?)
}

extension Networkable {
    var decoder: JSONDecoder {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.timeZone = .gmt
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .formatted(dateFormatter)
        decoder.keyDecodingStrategy = .convertFromSnakeCase

        return decoder
    }

    var encoder: JSONEncoder {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.timeZone = .gmt
        let encoder = JSONEncoder()
        encoder.outputFormatting = .prettyPrinted
        encoder.keyEncodingStrategy = .convertToSnakeCase

        return encoder
    }

    var urlSession: URLSession {
        URLSession.shared
    }

    func securedSession(withToken token: String) -> URLSession {
        let authValue = "Bearer \(token)"

        let sessionConfig = URLSessionConfiguration.default
        sessionConfig.httpAdditionalHeaders = ["Authorization": authValue]
        let session = URLSession(configuration: sessionConfig, delegate: self as? URLSessionDelegate, delegateQueue: nil)

        return session
    }

    func handleDataTask<T: NetworkResponse>(_ session: URLSession, from url: URL) async throws -> (response: T?, statusCode: Int?) {
        try await Task.retrying {
            let (data, response) = try await session.data(from: url)
            data.printPrittified()

            var statusCode: Int?
            if let httpResponse = response as? HTTPURLResponse {
                statusCode = httpResponse.statusCode
            }

            let decodedResponse = try? decoder.decode(T.self, from: data)
            return (decodedResponse, statusCode)
        }
        .value
    }

    func handleDataTask<T: NetworkResponse>(_ session: URLSession, for urlRequest: URLRequest) async throws -> (response: T?, statusCode: Int?) {
        try await Task.retrying {
            let (data, response) = try await session.data(for: urlRequest)
            data.printPrittified()

            var statusCode: Int?
            if let httpResponse = response as? HTTPURLResponse {
                statusCode = httpResponse.statusCode
            }

            let decodedResponse: T? = try? decoder.decode(T?.self, from: data)
            return (decodedResponse, statusCode)
        }
        .value
    }
}

struct BaseURL {
    // TODO: Move it to strings
//    static let shared = "http://0.0.0.0:8080"
    static let shared = "https://hoops-14m3.onrender.com"
}
