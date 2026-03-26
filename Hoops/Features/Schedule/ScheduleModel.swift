//
//  ScheduleModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 12.01.2026.
//

import Foundation

struct ScheduleItemModelData: Identifiable {
    let gameId: String
    let resultDescription: String?
    let homeTeamName: String
    let homeTeamLogo: URL?
    let awayTeamName: String
    let awayTeamLogo: URL?
    let leaders: [ScheduleGameLeaderModelData]
    let date: String?
    let broadcast: String?

    var id: String { gameId }

    init(withResponse response: ScheduleItemResponse) {
        gameId = response.gameId
        resultDescription = response.result
        homeTeamName = response.homeTeam.name
        homeTeamLogo = URL(string: response.homeTeam.logo)
        awayTeamName = response.awayTeam.name
        awayTeamLogo = URL(string: response.awayTeam.logo)
        if let leadersResponse = response.leaders {
            leaders = leadersResponse.map { .init(withResponse: $0) }

        } else {
            leaders = []
        }
        date = response.date
        broadcast = response.broadcast
    }
}

struct ScheduleGameLeaderModelData: Identifiable {
    let playerId: String
    let playerName: String
    let playerHeadshot: URL?
    let statDescription: String
    let status: String

    var id: String { playerId }

    init(withResponse response: ScheduleGameLeaderResponse) {
        playerId = response.playerId
        playerName = response.playerName
        playerHeadshot = URL(string: response.playerHeadshot)
        statDescription = response.stat
        status = response.status.rawValue.uppercased()
    }
}

struct ScheduleModel {
    private let service: ScheduleService

    init() {
        service = ScheduleServiceImplemented()
    }

    func getSchedule() async throws -> ScheduleResponse {
        try await service.getSchedule()
    }
}
