//
//  StatsService.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 13.01.2026.
//

import Foundation

protocol StatsService: Networkable {
    func getStats() async throws -> StatsResponse
}

struct StatsServiceImplemented: StatsService {
    func getStats() async throws -> StatsResponse {
        guard let url = URL.Stats.get() else { throw NetworkError.invalidEndpoint }

        let (response, _): (StatsResponse?, Int?) = try await handleDataTask(urlSession, from: url)

        if let response {
            return response

        } else {
            throw NetworkError.failed
        }
    }
}
