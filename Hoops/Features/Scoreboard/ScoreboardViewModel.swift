//
//  ScoreboardViewModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 6.01.2026.
//

import Combine
import Foundation

@MainActor
class ScoreboardViewModel: ObservableObject {
    @Published var scoreboard: [ScoreboardItemModelData] = []
    @Published var date: String = ""

    @Published private(set) var state = ViewState.idle

    private let model: ScoreboardModel

    init() {
        model = ScoreboardModel()
    }

    func fetchData(_ shouldReset: Bool = false) {
        if shouldReset {
            scoreboard.removeAll()
            date = ""
        }
        
        state = .loading
        Task {
            do {
                let response = try await model.getScoreboard()
                try await Task.sleep(for: .seconds(1))
                scoreboard = response.scoreboard.map { .init(withResponse: $0) }
                date = response.date
                state = .done

            } catch {
                print(error.localizedDescription)
                state = .failed
            }
        }
    }
}
