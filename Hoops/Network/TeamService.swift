//
//  TeamService.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 3.01.2026.
//

import Foundation

protocol TeamService: Networkable {
    func get(withId id: String) async throws -> TeamOverviewResponse
}

struct TeamServiceImplemented: TeamService {
    func get(withId id: String) async throws -> TeamOverviewResponse {
        guard let url = URL.Team.get(teamId: id) else { throw NetworkError.invalidEndpoint }

        let (response, _): (TeamOverviewResponse?, Int?) = try await handleDataTask(urlSession, from: url)

        if let response {
            return response

        } else {
            throw NetworkError.failed
        }
    }
}
