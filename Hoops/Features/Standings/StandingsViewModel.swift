//
//  StandingsViewModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 12.01.2026.
//

import Combine
import Foundation

@MainActor
class StandingsViewModel: ObservableObject {
    @Published var standings: [StandingsModelData] = []

    let segments: [String] = ["EASTERN", "WESTERN"]

    @Published var selectedSegment: String = "EASTERN"
    @Published private(set) var state = ViewState.idle

    private let model: StandingsModel

    init() {
        model = StandingsModel()
    }

    func fetchData(_ shouldReset: Bool = false) {
        if shouldReset {
            standings.removeAll()
        }
        
        state = .loading
        Task {
            do {
                let response = try await model.getStandings()
                try await Task.sleep(for: .seconds(1))
                self.standings = response.map { .init(withResponse: $0) }
                state = .done

            } catch {
                print(error.localizedDescription)
                state = .failed
            }
        }
    }
}
