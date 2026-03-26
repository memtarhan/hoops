//
//  NetworkResponse.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 3.01.2026.
//

import Foundation

protocol NetworkResponse: Decodable { }

struct TeamOverviewResponse: NetworkResponse {
    let team: TeamInfoResponse
    let statLeaders: [StatLeaderResponse]
    let injuries: [InjuryOverviewResponse]
    let schedule: ScheduleOverviewResponse
    let standings: TeamShortStandingsResponse
}

struct TeamShortStandingsResponse: NetworkResponse {
    let title: String
    let headers: [String]
    let standings: [[String]]
}

struct TeamInfoResponse: NetworkResponse {
    let shortName: String
    let fullName: String
    let seat: String
    let record: String
    let logo: String
}

struct StatLeaderResponse: NetworkResponse {
    let statDescription: String
    let statValue: String
    let playerName: String
    let playerPosition: String
    let playerHeadshot: String
    let playerId: String
}

struct ScheduleOverviewResponse: NetworkResponse {
    let title: String
    let subtitle: String
    let games: [ScheduleItemOverviewResponse]
}

struct ScheduleItemOverviewResponse: NetworkResponse {
    let gameId: String
    let isHomeGame: Bool
    let result: GameResultType?
    let score: String?
    let broadcast: String?
    let opponent: ScheduleItemOpponentResponse
    let date: ScheduleItemDateResponse?
}

struct ScheduleItemDateResponse: NetworkResponse {
    let date: String
    let time: String
}

struct ScheduleItemOpponentResponse: NetworkResponse {
    let name: String
    let shortName: String
    let logo: String
}

struct InjuryOverviewResponse: NetworkResponse {
    let playerId: String
    let playerName: String
    let playerNumber: Int
    let playerPosition: String
    let playerHeadshot: String
    let playerStatus: String
}

struct ScoreboardResponse: NetworkResponse {
    let date: String
    let scoreboard: [ScoreboardItemResponse]
}

struct ScoreboardItemResponse: NetworkResponse {
    let winner: GameSideType
    let gameId: String
    let home: ScoreboardSideResponse
    let away: ScoreboardSideResponse
    let performers: [ScoreboardPerformerResponse]
    let location: ScoreboardLocationResponse
}

struct ScoreboardSideResponse: NetworkResponse {
    let team: ScoreboardSideTeamInfoResponse
    let record: ScoreboardSideRecordResponse
    let scoresPerPeriods: [Int]
    let totalScore: Int
}

struct ScoreboardSideTeamInfoResponse: NetworkResponse {
    let fullName: String
    let shortName: String
    let shortNameId: String
    let logo: String
}

struct ScoreboardSideRecordResponse: NetworkResponse {
    let totalWins: Int
    let totalLosses: Int
    let awayWins: Int?
    let awayLosses: Int?
    let homeWins: Int?
    let homeLosses: Int?
}

struct ScoreboardPerformerResponse: NetworkResponse {
    let playerId: String
    let playerName: String
    let playerHeadshot: String
    let playerDescription: String
    let stats: [ScoreboardPerformerStatsResponse]
}

struct ScoreboardPerformerStatsResponse: NetworkResponse {
    let description: String
    let value: String
}

struct ScoreboardLocationResponse: NetworkResponse {
    let venue: String
    let location: String
}

enum GameSideType: String, NetworkResponse {
    case home
    case away
}

enum GameResultType: String, NetworkResponse {
    case win
    case loss

    var symbol: String {
        switch self {
        case .win: return "W"
        case .loss: return "L"
        }
    }
}

// MARK: - StandingsResponse

struct StandingsResponse: NetworkResponse {
    let response: [StandingConferenceResponse]
}

// MARK: - Response

struct StandingConferenceResponse: NetworkResponse {
    let title: String
    let standings: [StandingItemResponse]
}

// MARK: - Standing

struct StandingItemResponse: NetworkResponse {
    let team: StandingTeamResponse
    let stats: [StatItemResponse]
}

// MARK: - Stat

struct StatItemResponse: NetworkResponse {
    let value: String
    let title: StandingStatItemTitle
    let description: StandingStatItemDescription
}

enum StandingStatItemDescription: String, NetworkResponse {
    case averagePointDifferential = "Average Point Differential"
    case awayRecord = "Away Record"
    case conferenceRecord = "Conference Record"
    case currentStreak = "Current Streak"
    case divisionRecord = "Division Record"
    case gamesBack = "Games Back"
    case homeRecord = "Home Record"
    case losses = "Losses"
    case opponentPointsPerGame = "Opponent Points Per Game"
    case pointsPerGame = "Points Per Game"
    case recordLast10Games = "Record last 10 games"
    case winningPercentage = "Winning Percentage"
    case wins = "Wins"
}

enum StandingStatItemTitle: String, NetworkResponse {
    case away = "AWAY"
    case conf = "CONF"
    case diff = "DIFF"
    case div = "DIV"
    case gb = "GB"
    case home = "HOME"
    case l = "L"
    case l10 = "L10"
    case oppPpg = "OPP PPG"
    case pct = "PCT"
    case ppg = "PPG"
    case strk = "STRK"
    case w = "W"
}

// MARK: - Team

struct StandingTeamResponse: NetworkResponse {
    let id: String
    let name: String
    let logo: String
    let seat: Int
}

// MARK: - ScheduleResponse

struct ScheduleResponse: NetworkResponse {
    let date: String
    let schedule: [ScheduleItemResponse]
}

// MARK: - ScheduleResponseElement

struct ScheduleItemResponse: NetworkResponse {
    let awayTeam: ScheduleTeamResponse
    let homeTeam: ScheduleTeamResponse
    let gameId: String
    let result: String?
    let leaders: [ScheduleGameLeaderResponse]?
    let date: String?
    let broadcast: String?
}

// MARK: - Team

struct ScheduleTeamResponse: NetworkResponse {
    let id: String
    let name: String
    let logo: String
}

// MARK: - Leader

struct ScheduleGameLeaderResponse: NetworkResponse {
    let playerId: String
    let playerName: String
    let playerHeadshot: String
    let stat: String
    let status: ScheduleGameLeaderStatusType
}

enum ScheduleGameLeaderStatusType: String, NetworkResponse {
    case winnerHigh = "Winner High"
    case loserHigh = "Loser High"
}

// MARK: - StatsResponse

struct StatsResponse: NetworkResponse {
    let players: StatItemsResponse
    let teams: StatItemsResponse
}

// MARK: - Players

struct StatItemsResponse: NetworkResponse {
    let offensiveLeaders: FensiveLeadersResponse
    let defensiveLeaders: FensiveLeadersResponse
}

// MARK: - FensiveLeaders

struct FensiveLeadersResponse: NetworkResponse {
    let title: String
    let stats: [StatItemOverviewResponse]
}

// MARK: - Stat

struct StatItemOverviewResponse: NetworkResponse {
    let title: String
    let description: String
    let items: [StatItemDetailResponse]
}

// MARK: - Item

struct StatItemDetailResponse: NetworkResponse {
    let id: String
    let name: String
    let description: String
    let photo: String
    let stat: String
    let rank: Int
}

// MARK: - GameResponse

struct GameResponse: NetworkResponse {
    let gameLeaders: [GameLeadersResponse]
    let teamStats: GameTeamStatsResponse
    let gameInformation: GameInformationResponse
}

// MARK: - GameInformation

struct GameInformationResponse: NetworkResponse {
    let awayTeam: GameInformationAwayTeamResponse
    let homeTeam: GameInformationHomeTeamResponse
    let scoreboard: GameScoreboardResponse?
}

// MARK: - GameInformationAwayTeam

struct GameInformationAwayTeamResponse: NetworkResponse {
    let teamName: String
    let teamShortName: String
    let teamIndicator: String
    let logo: String
    let totalWins: Int
    let totalLosses: Int
    let awayWins: Int
    let awayLosses: Int
    let totalScore: Int?
}

// MARK: - GameInformationHomeTeam

struct GameInformationHomeTeamResponse: NetworkResponse {
    let teamName: String
    let teamShortName: String
    let teamIndicator: String
    let logo: String
    let totalWins: Int
    let totalLosses: Int
    let totalScore: Int?
    let homeWins: Int
    let homeLosses: Int
}

// MARK: - Scoreboard

struct GameScoreboardResponse: NetworkResponse {
    let status: String
    let awayTeam: GameScoreboardTeamResponse
    let homeTeam: GameScoreboardTeamResponse
}

// MARK: - ScoreboardAwayTeam

struct GameScoreboardTeamResponse: NetworkResponse {
    let totalScore: Int
    let periods: [Int]
    let indicator: String
}

// MARK: - GameLeader

struct GameLeadersResponse: NetworkResponse {
    let description: String
    let players: [GamePlayerResponse]
}

// MARK: - Player

struct GamePlayerResponse: NetworkResponse {
    let name: String
    let playerId: String
    let playerHeadshot: String
    let statValue: String
    let playerNumber: String
    let statDetails: String
}

// MARK: - GameTeamStatsResponse

struct GameTeamStatsResponse: NetworkResponse {
    let awayTeam: GameTeamStatsInfoResponse
    let homeTeam: GameTeamStatsInfoResponse
    let stats: [GameTeamsStatResponse]
}

// MARK: - GameTeamStatsInfoResponse

struct GameTeamStatsInfoResponse: NetworkResponse {
    let name: String
    let logo: String
    let color: String
}

// MARK: - GameTeamsStatResponse

struct GameTeamsStatResponse: NetworkResponse {
    let description: String
    let type: GameTeamStatType
    let awayTeam: GameTeamStatResponse
    let homeTeam: GameTeamStatResponse
}

// MARK: - GameTeamStatResponse

struct GameTeamStatResponse: NetworkResponse {
    let percentage: Int
    let madeAttempts: Int?
    let totalAttempts: Int?
    let total: Double?
}

enum GameTeamStatType: String, NetworkResponse {
    case percentage
    case total
}

// MARK: - PlayerResponse

struct PlayerResponse: NetworkResponse {
    let info: PlayerInfoResponse
    let details: PlayerDetailsResponse
    let stats: PlayerStatsResponse
}

// MARK: - PlayerDetailsResponse

struct PlayerDetailsResponse: NetworkResponse {
    let height: String
    let weight: String
    let birthdate: String
    let age: Int
    let draftInfo: String
    let status: String
    let experience: String?
}

// MARK: - PlayerInfoResponse

struct PlayerInfoResponse: NetworkResponse {
    let name: String
    let number: String
    let position: String
    let playerId: String
    let headshot: String
    let teamName: String
    let teamLogo: String
}

// MARK: - PlayerStatsResponse

struct PlayerStatsResponse: NetworkResponse {
    let title: String
    let stats: [PlayerStatResponse]
}

// MARK: - PlayerStatResponse

struct PlayerStatResponse: NetworkResponse {
    let label: String
    let value: String
    let position: String
}
