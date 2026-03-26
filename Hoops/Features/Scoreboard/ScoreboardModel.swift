//
//  ScoreboardModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 6.01.2026.
//

import Foundation

struct ScoreboardModelData: NetworkResponse {
    let date: String
    let scoreboard: [ScoreboardItemResponse]
}

struct ScoreboardItemModelData: Identifiable, Equatable {
    let winner: GameSideType
    let gameId: String
    let home: ScoreboardSideModelData
    let away: ScoreboardSideModelData
    let performers: [ScoreboardPerformerModelData]
    let location: ScoreboardLocationModelData

    var id: String { gameId }

    var periodsDescriptions: [String] {
        var descriptions: [String] = ["1", "2", "3", "4"]

        if home.scoresPerPeriods.count > 4 {
            for index in 1 ... home.scoresPerPeriods.count - 4 {
                descriptions.append("OT\(index)")
            }
        }

        return descriptions
    }

    init(withResponse response: ScoreboardItemResponse) {
        winner = response.winner
        gameId = response.gameId
        home = .init(withResponse: response.home)
        away = .init(withResponse: response.away)
        performers = response.performers.map { .init(withResponse: $0) }
        location = .init(venue: response.location.venue, location: response.location.location)
    }

    static func == (lhs: ScoreboardItemModelData, rhs: ScoreboardItemModelData) -> Bool {
        lhs.gameId == rhs.gameId
    }
}

struct ScoreboardSideModelData: Identifiable {
    let team: ScoreboardSideTeamInfoModelData
    let record: ScoreboardSideRecordModelData
    let scoresPerPeriods: [Int]
    let totalScore: Int

    var id: String { team.shortNameId }

    init(withResponse response: ScoreboardSideResponse) {
        team = .init(withResponse: response.team)
        record = .init(withResponse: response.record)
        scoresPerPeriods = response.scoresPerPeriods
        totalScore = response.totalScore
    }
}

struct ScoreboardSideTeamInfoModelData: NetworkResponse {
    let fullName: String
    let shortName: String
    let shortNameId: String
    let logo: URL?

    init(withResponse response: ScoreboardSideTeamInfoResponse) {
        fullName = response.fullName
        shortName = response.shortName
        shortNameId = response.shortNameId
        logo = URL(string: response.logo)
    }
}

struct ScoreboardSideRecordModelData {
    let totalWins: Int
    let totalLosses: Int
    let recordDescription: String

    init(withResponse response: ScoreboardSideRecordResponse) {
        totalWins = response.totalWins
        totalLosses = response.totalLosses

        let totalRecordDescription = "\(response.totalWins)-\(response.totalLosses)"
        var awayHomeRecordDescription = ""

        if let awayWins = response.awayWins,
           let awayLosses = response.awayLosses {
            awayHomeRecordDescription = "\(awayWins)-\(awayLosses) Away"

        } else if let homeWins = response.homeWins,
                  let homeLosses = response.homeLosses {
            awayHomeRecordDescription = "\(homeWins)-\(homeLosses) Home"

        } else {
            awayHomeRecordDescription = ""
        }

        recordDescription = "(\(totalRecordDescription)) (\(awayHomeRecordDescription))"
    }
}

struct ScoreboardPerformerModelData: Identifiable {
    let playerId: String
    let playerName: String
    let playerHeadshot: URL?
    let playerDescription: String
    let stats: [ScoreboardPerformerStatsModelData]

    var id: String { playerId }

    init(withResponse response: ScoreboardPerformerResponse) {
        playerId = response.playerId
        playerName = response.playerName
        playerHeadshot = URL(string: response.playerHeadshot)
        playerDescription = response.playerDescription
        stats = response.stats.map { .init(withResponse: $0) }
    }
}

struct ScoreboardPerformerStatsModelData {
    let description: String
    let value: String

    init(withResponse response: ScoreboardPerformerStatsResponse) {
        description = response.description
        value = response.value
    }
}

struct ScoreboardLocationModelData {
    let venue: String
    let location: String
}

struct ScoreboardModel {
    private let service: ScoreboardService

    init() {
        service = ScoreboardServiceImplemented()
    }

    func getScoreboard() async throws -> ScoreboardResponse {
        try await service.getScoreboard()
    }
}
