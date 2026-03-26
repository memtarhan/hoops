//
//  StandingsModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 12.01.2026.
//

import Foundation

struct StandingsModelData: Identifiable {
    let title: String
    let standings: [StandingItemModelData]

    var id: String { title }

    init(withResponse response: StandingConferenceResponse) {
        title = response.title
        standings = response.standings.map { .init(withResponse: $0) }
    }
}

struct StandingItemModelData: Identifiable {
    let team: StandingTeamModelData
    let stats: [StandingStatsModelData]

    var id: String { team.id }

    init(withResponse response: StandingItemResponse) {
        team = .init(withResponse: response.team)
        stats = response.stats.map { .init(withResponse: $0) }
    }
}

struct StandingTeamModelData: Identifiable {
    let id: String
    let name: String
    let logo: URL?
    let seat: Int

    init(withResponse response: StandingTeamResponse) {
        id = response.id
        name = response.name
        logo = URL(string: response.logo)
        seat = response.seat
    }
}

struct StandingStatsModelData: Identifiable {
    let value: String
    let title: StandingStatItemTitle
    let description: StandingStatItemDescription
    
    var id: String {
        value + title.rawValue + description.rawValue
    }

    init(withResponse response: StatItemResponse) {
        value = response.value
        title = response.title
        description = response.description
    }
}

struct StandingsModel {
    private let service: StandingsService

    init() {
        service = StandingsServiceImplemented()
    }

    func getStandings() async throws -> [StandingConferenceResponse] {
        try await service.getStandings().response
    }
}
