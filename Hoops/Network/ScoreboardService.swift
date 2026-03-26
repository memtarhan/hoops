//
//  ScoreboardService.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 6.01.2026.
//

import Foundation

protocol ScoreboardService: Networkable {
    func getScoreboard() async throws -> ScoreboardResponse
}

struct ScoreboardServiceImplemented: ScoreboardService {
    func getScoreboard() async throws -> ScoreboardResponse {
        guard let url = URL.Scoreboard.get() else { throw NetworkError.invalidEndpoint }

        let (response, _): (ScoreboardResponse?, Int?) = try await handleDataTask(urlSession, from: url)

        if let response {
            return response

        } else {
            throw NetworkError.failed
        }
    }
}
