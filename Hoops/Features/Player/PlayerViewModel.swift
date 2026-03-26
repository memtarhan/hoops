//
//  PlayerViewModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 19.01.2026.
//

import Combine
import Foundation

@MainActor
class PlayerViewModel: ObservableObject {
    @Published var player: PlayerModelData? = nil

    @Published private(set) var state = ViewState.idle

    private let model: PlayerModel

    init() {
        model = PlayerModel()
    }

    func fetchData(withId id: String) {
        state = .loading

        Task {
            do {
                let response = try await model.getPlayer(withId: id)
                player = PlayerModelData(withResponse: response)
                state = .done

            } catch {
                print(error.localizedDescription)
                state = .failed
            }
        }
    }
}
