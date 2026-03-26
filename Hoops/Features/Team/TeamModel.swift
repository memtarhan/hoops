//
//  TeamModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 3.01.2026.
//

import Foundation

struct TeamModelData {
    let info: TeamInfoModelData
    let statLeaders: [StatLeaderModelData]
    let injuries: [InjuryOverviewModelData]
    let schedule: ScheduleOverviewModelData
    let standings: TeamShortStandingsModelData

    init(withResponse response: TeamOverviewResponse) {
        info = .init(withResponse: response.team)
        statLeaders = response.statLeaders.map { .init(withResponse: $0) }
        injuries = response.injuries.map { .init(withResponse: $0) }
        schedule = .init(withResponse: response.schedule)
        standings = .init(withResponse: response.standings)
    }
}

struct TeamInfoModelData {
    let shortName: String
    let fullName: String
    let seat: String
    let record: String
    let logo: URL?

    init(withResponse response: TeamInfoResponse) {
        shortName = response.shortName
        fullName = response.fullName
        seat = response.seat
        record = response.record
        logo = URL(string: response.logo)
    }
}

struct TeamShortStandingsModelData {
    let title: String
    let headers: [String]
    let standings: [[String]]

    init(withResponse response: TeamShortStandingsResponse) {
        title = response.title
        headers = response.headers
        standings = response.standings
    }
}

struct StatLeaderModelData: Identifiable {
    let statDescription: String
    let statValue: String
    let playerId: String
    let playerName: String
    let playerPosition: String
    let playerHeadshot: URL?

    var id: String { statDescription + statValue }

    init(withResponse response: StatLeaderResponse) {
        playerId = response.playerId
        playerName = response.playerName
        playerPosition = response.playerPosition
        playerHeadshot = URL(string: response.playerHeadshot)
        statDescription = response.statDescription
        statValue = response.statValue
    }
}

struct ScheduleOverviewModelData {
    let title: String
    let subtitle: String
    let games: [ScheduleItemOverviewModelData]

    init(withResponse response: ScheduleOverviewResponse) {
        title = response.title
        subtitle = response.subtitle
        games = response.games.map { .init(withResponse: $0) }
    }
}

struct ScheduleItemOverviewModelData: Identifiable {
    let gameId: String
    let vsAt: String
    let opponentName: String
    let opponentLogo: URL?
    let score: String?
    let result: String?
    let date: String?
    let time: String?

    var id: String { gameId }

    init(withResponse response: ScheduleItemOverviewResponse) {
        gameId = response.gameId
        vsAt = response.isHomeGame ? "vs" : "@"
        opponentName = response.opponent.shortName
        opponentLogo = URL(string: response.opponent.logo)
        score = response.score
        result = response.result?.symbol
        date = response.date?.date
        time = response.date?.time
    }
}

struct InjuryOverviewModelData: Identifiable {
    let playerId: String
    let playerName: String
    let playerNumber: Int
    let playerPosition: String
    let playerHeadshot: URL?
    let playerStatus: String

    var id: String { playerId }

    init(withResponse response: InjuryOverviewResponse) {
        playerId = response.playerId
        playerName = response.playerName
        playerNumber = response.playerNumber
        playerPosition = response.playerPosition
        playerHeadshot = URL(string: response.playerHeadshot)
        playerStatus = response.playerStatus
    }
}

struct TeamModel {
    private let teamService: TeamService

    init() {
        teamService = TeamServiceImplemented()
    }

    func getTeam(withId id: String) async throws -> TeamOverviewResponse {
        try await teamService.get(withId: id)
    }
}
