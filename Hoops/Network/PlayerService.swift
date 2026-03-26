//
//  PlayerService.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 19.01.2026.
//

import Foundation

protocol PlayerService: Networkable {
    func get(withId id: String) async throws -> PlayerResponse
}

struct PlayerServiceImplemented: PlayerService {
    func get(withId id: String) async throws -> PlayerResponse {
        guard let url = URL.Player.get(playerId: id) else { throw NetworkError.invalidEndpoint }

        let (response, _): (PlayerResponse?, Int?) = try await handleDataTask(urlSession, from: url)

        if let response {
            return response

        } else {
            throw NetworkError.failed
        }
    }
}
