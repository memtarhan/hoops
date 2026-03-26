//
//  StatsViewModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 13.01.2026.
//

import Combine
import Foundation

@MainActor
class StatsViewModel: ObservableObject {
    @Published var players: StatItemsModelData? = nil
    @Published var teams: StatItemsModelData? = nil
    @Published var selectedStatType: LeagueStatType = .players

    let segments: [String] = ["OFFENSIVE", "DEFENSIVE"]

    @Published var selectedSegment: String = "OFFENSIVE"
    @Published private(set) var state = ViewState.idle

    private let model: StatsModel

    init() {
        model = StatsModel()
    }

    func fetchData(_ shouldReset: Bool = false) {
        if shouldReset {
            players = nil
            teams = nil
        }
        
        state = .loading
        Task {
            do {
                let response = try await model.getStats()
                try await Task.sleep(for: .seconds(1))
                let modelData = StatsModelData(withResponse: response)
                players = modelData.players
                teams = modelData.teams
                state = .done

            } catch {
                print(error.localizedDescription)
                state = .failed
            }
        }
    }
}
