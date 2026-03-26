//
//  GameDetailsViewModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 14.01.2026.
//

import Combine
import Foundation

@MainActor
class GameDetailsViewModel: ObservableObject {
    @Published var gameDetails: GameDetailsModelData? = nil

    @Published private(set) var state = ViewState.idle

    private let model: GameDetailsModel

    init() {
        model = GameDetailsModel()
    }

    func fetchData(withId id: String) {
        state = .loading

        Task {
            do {
                let response = try await model.getGameDetails(withId: id)
                gameDetails = GameDetailsModelData(withResponse: response)
                state = .done

            } catch {
                print(error.localizedDescription)
                state = .failed
            }
        }
    }
}
