//
//  TeamViewModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 3.01.2026.
//

import Combine
import Foundation

@MainActor
class TeamViewModel: ObservableObject {
    @Published var team: TeamModelData? = nil
    @Published private(set) var state = ViewState.idle

    private let model: TeamModel

    init() {
        model = TeamModel()
    }

    func fetchData(withId id: String) {
        state = .loading
        Task {
            do {
                let response = try await model.getTeam(withId: id)
                team = .init(withResponse: response)
                state = .done

            } catch {
                print(error.localizedDescription)
                state = .failed
            }
        }
    }
}
