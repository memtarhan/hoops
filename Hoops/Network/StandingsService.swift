//
//  StandingsService.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 12.01.2026.
//

import Foundation

protocol StandingsService: Networkable {
    func getStandings() async throws -> StandingsResponse
}

struct StandingsServiceImplemented: StandingsService {
    func getStandings() async throws -> StandingsResponse {
        guard let url = URL.Standings.get() else { throw NetworkError.invalidEndpoint }

        let (response, _): (StandingsResponse?, Int?) = try await handleDataTask(urlSession, from: url)

        if let response {
            return response

        } else {
            throw NetworkError.failed
        }
    }
}
