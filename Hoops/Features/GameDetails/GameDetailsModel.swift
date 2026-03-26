//
//  GameDetailsModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 14.01.2026.
//

import Foundation

struct GameDetailsModelData {
    let scoreboard: GameScoreboardModelData?
    let awayTeamInformation: GameInformationTeamModelData
    let homeTeamInformation: GameInformationTeamModelData
    let gameLeaders: GameLeadersModelData
    let teamStats: GameDetailsTeamStatsModelData

    init(withResponse response: GameResponse) {
        let gameInformation = response.gameInformation
        if let scoreboardResponse = gameInformation.scoreboard {
            scoreboard = .init(withResponse: scoreboardResponse)
            
        } else {
            scoreboard = nil 
        }
        awayTeamInformation = .init(withResponse: gameInformation.awayTeam)
        homeTeamInformation = .init(withResponse: gameInformation.homeTeam)
        gameLeaders = .init(withResponse: response)
        teamStats = .init(withResponse: response.teamStats)
    }
}

struct GameLeadersModelData {
    let awayTeamName: String
    let awayTeamLogo: URL?
    let homeTeamName: String
    let homeTeamLogo: URL?
    let leaders: [GameLeaderModelData]

    init(withResponse response: GameResponse) {
        awayTeamName = response.gameInformation.awayTeam.teamIndicator
        awayTeamLogo = URL(string: response.gameInformation.awayTeam.logo)
        homeTeamName = response.gameInformation.homeTeam.teamIndicator
        homeTeamLogo = URL(string: response.gameInformation.homeTeam.logo)
        leaders = response.gameLeaders.map { .init(withResponse: $0) }
    }
}

struct GameLeaderModelData: Identifiable {
    let awayPlayer: GamePlayerModelData
    let homePlayer: GamePlayerModelData
    let description: String

    var id: String { description }

    init(withResponse response: GameLeadersResponse) {
        awayPlayer = .init(withResponse: response.players[0])
        homePlayer = .init(withResponse: response.players[1])
        description = response.description
    }
}

struct GamePlayerModelData {
    let name: String
    let playerId: String
    let playerHeadshot: URL?
    let statValue: String
    let playerNumber: String
    let statDetails: String

    init(withResponse response: GamePlayerResponse) {
        name = response.name
        playerId = response.playerId
        playerHeadshot = URL(string: response.playerHeadshot)
        statValue = response.statValue
        playerNumber = response.playerNumber
        statDetails = response.statDetails
    }
}

struct GameInformationTeamModelData {
    let name: String
    let shortName: String
    let logo: URL?
    let statsDescription: String
    let totalScore: Int?

    var id: String { shortName.lowercased() }

    init(withResponse response: GameInformationHomeTeamResponse) {
        name = response.teamName
        shortName = response.teamShortName
        logo = URL(string: response.logo)
        let totalStatsDescription = "\(response.totalWins)-\(response.totalLosses)"
        let awayHomeStatsDescription = "\(response.homeWins)-\(response.homeLosses) Home"
        statsDescription = "\(totalStatsDescription), \(awayHomeStatsDescription)"
        totalScore = response.totalScore
    }

    init(withResponse response: GameInformationAwayTeamResponse) {
        name = response.teamName
        logo = URL(string: response.logo)
        shortName = response.teamShortName
        let totalStatsDescription = "\(response.totalWins)-\(response.totalLosses)"
        let awayHomeStatsDescription = "\(response.awayWins)-\(response.awayLosses) Away"
        statsDescription = "\(totalStatsDescription), \(awayHomeStatsDescription)"
        totalScore = response.totalScore
    }
}

struct GameScoreboardModelData {
    let status: String
    let awayTeam: GameScoreboardTeamModelData
    let homeTeam: GameScoreboardTeamModelData

    var periodsDescriptions: [String] {
        var descriptions: [String] = ["1", "2", "3", "4"]

        if awayTeam.scores.count > 4 {
            for index in 1 ... awayTeam.scores.count - 4 {
                descriptions.append("OT\(index)")
            }
        }

        return descriptions
    }

    init(withResponse response: GameScoreboardResponse) {
        status = response.status
        awayTeam = .init(withResponse: response.awayTeam)
        homeTeam = .init(withResponse: response.homeTeam)
    }
}

struct GameScoreboardTeamModelData {
    let totalScore: Int
    let scores: [Int]
    let indicator: String

    init(withResponse response: GameScoreboardTeamResponse) {
        totalScore = response.totalScore
        scores = response.periods
        indicator = response.indicator
    }
}

struct GameDetailsTeamStatsModelData {
    let awayTeam: GameTeamStatsInfoModelData
    let homeTeam: GameTeamStatsInfoModelData
    let stats: [GameTeamsStatModelData]

    init(withResponse response: GameTeamStatsResponse) {
        awayTeam = .init(withResponse: response.awayTeam)
        homeTeam = .init(withResponse: response.homeTeam)
        stats = response.stats.map { .init(withResponse: $0) }
    }
}

struct GameTeamStatsInfoModelData {
    let name: String
    let logo: URL?
    let color: String

    init(withResponse response: GameTeamStatsInfoResponse) {
        name = response.name
        logo = URL(string: response.logo)
        color = response.color // TODO: Add # maybe?
    }
}

struct GameTeamsStatModelData: Identifiable {
    let description: String
    let type: GameTeamStatType
    let awayTeam: GameTeamStatModelData
    let homeTeam: GameTeamStatModelData

    var id: String { description }

    init(withResponse response: GameTeamsStatResponse) {
        description = response.description
        type = response.type
        awayTeam = .init(withResponse: response.awayTeam)
        homeTeam = .init(withResponse: response.homeTeam)
    }
}

struct GameTeamStatModelData {
    let percentage: Int
    let percentageValue: Double
    let madeAttempts: Int?
    let totalAttempts: Int?
    let total: Double?

    init(withResponse response: GameTeamStatResponse) {
        percentage = response.percentage
        percentageValue = Double(response.percentage) / 100
        madeAttempts = response.madeAttempts
        totalAttempts = response.totalAttempts
        total = response.total
    }
}

struct GameDetailsModel {
    private let service: GameService

    init() {
        service = GameServiceImplemented()
    }

    func getGameDetails(withId id: String) async throws -> GameResponse {
        return try await service.getGameDetails(withId: id)
    }
}
