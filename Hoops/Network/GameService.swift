//
//  GameService.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 14.01.2026.
//

import Foundation

protocol GameService: Networkable {
    func getGameDetails(withId id: String) async throws -> GameResponse
}

struct GameServiceImplemented: GameService {
    func getGameDetails(withId id: String) async throws -> GameResponse {
        guard let url = URL.Game.get(gameId: id) else { throw NetworkError.invalidEndpoint }

        let (response, _): (GameResponse?, Int?) = try await handleDataTask(urlSession, from: url)

        if let response {
            return response

        } else {
            throw NetworkError.failed
        }
    }
}
