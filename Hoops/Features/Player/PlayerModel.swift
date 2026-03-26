//
//  PlayerModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 19.01.2026.
//

import Foundation

struct PlayerModelData {
    let info: PlayerInfoModelData
    let details: PlayerDetailsModelData
    let stats: PlayerStatsModelData

    init(withResponse response: PlayerResponse) {
        info = .init(withResponse: response.info)
        details = .init(withResponse: response.details)
        stats = .init(withResponse: response.stats)
    }
}

struct PlayerDetailsModelData {
    let height: String
    let weight: String
    let birthdate: String
    let age: Int
    let draftInfo: String
    let status: String
    let experience: String?
    
    var heightWeightDescription: String {
        "\(height), \(weight)"
    }
    
    var birthDateDescription: String {
        "\(birthdate) (\(age))"
    }

    init(withResponse response: PlayerDetailsResponse) {
        height = response.height
        weight = response.weight
        birthdate = response.birthdate
        age = response.age
        draftInfo = response.draftInfo
        status = response.status
        experience = response.experience
    }
}

struct PlayerInfoModelData {
    let name: String
    let number: String
    let position: String
    let playerId: String
    let headshot: URL?
    let teamName: String
    let teamLogo: URL?

    init(withResponse response: PlayerInfoResponse) {
        name = response.name
        number = response.number
        position = response.position
        playerId = response.playerId
        headshot = URL(string: response.headshot)
        teamName = response.teamName
        teamLogo = URL(string: response.teamLogo)
    }
}

struct PlayerStatsModelData {
    let title: String
    let stats: [PlayerStatModelData]

    init(withResponse response: PlayerStatsResponse) {
        title = response.title
        stats = response.stats.map { .init(withResponse: $0) }
    }
}

struct PlayerStatModelData: Identifiable {
    let label: String
    let value: String
    let position: String

    var id: String { label }

    init(withResponse response: PlayerStatResponse) {
        label = response.label
        value = response.value
        position = response.position
    }
}

struct PlayerModel {
    private let service: PlayerService

    init() {
        service = PlayerServiceImplemented()
    }

    func getPlayer(withId id: String) async throws -> PlayerResponse {
        try await service.get(withId: id)
    }
}
