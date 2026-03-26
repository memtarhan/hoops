//
//  StatsModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 13.01.2026.
//

import Foundation

enum LeagueStatType: String {
    case players
    case teams

    func toggle() -> Self {
        self == .players ? .teams : .players
    }

    var title: String {
        switch self {
        case .players:
            return "Player Stats"
        case .teams:
            return "Team Stats"
        }
    }
}

struct StatsModelData {
    let players: StatItemsModelData
    let teams: StatItemsModelData

    init(withResponse response: StatsResponse) {
        players = .init(withResponse: response.players, type: .players)
        teams = .init(withResponse: response.teams, type: .teams)
    }
}

struct StatItemsModelData {
    let offensiveLeaders: FensiveLeadersModelData
    let defensiveLeaders: FensiveLeadersModelData
    let type: LeagueStatType

    init(withResponse response: StatItemsResponse, type: LeagueStatType) {
        offensiveLeaders = .init(withResponse: response.offensiveLeaders)
        defensiveLeaders = .init(withResponse: response.defensiveLeaders)
        self.type = type
    }
}

struct FensiveLeadersModelData: Identifiable {
    let title: String
    let stats: [StatItemOverviewModelData]

    var id: String { title }

    init(withResponse response: FensiveLeadersResponse) {
        title = response.title
        stats = response.stats.map { .init(withResponse: $0) }
    }
}

struct StatItemOverviewModelData: Identifiable {
    let title: String
    let description: String
    let items: [StatItemDetailModelData]

    var id: String { title + description }

    init(withResponse response: StatItemOverviewResponse) {
        title = response.title
        description = response.description
        items = response.items.map { .init(withResponse: $0) }
    }
}

struct StatItemDetailModelData: Identifiable {
    let id: String
    let title: String
    let description: String
    let photo: URL?
    let statDescription: String
    let rank: Int

    init(withResponse response: StatItemDetailResponse) {
        id = response.id
        title = response.name
        description = response.description
        photo = URL(string: response.photo)
        statDescription = response.stat
        rank = response.rank
    }
}

struct StatsModel {
    private let service: StatsService

    init() {
        service = StatsServiceImplemented()
    }

    func getStats() async throws -> StatsResponse {
        try await service.getStats()
    }
}
