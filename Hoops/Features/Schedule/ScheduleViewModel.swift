//
//  ScheduleViewModel.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 12.01.2026.
//

import Combine
import Foundation

@MainActor
class ScheduleViewModel: ObservableObject {
    @Published var schedule: [ScheduleItemModelData] = []
    @Published var date: String = ""

    @Published private(set) var state = ViewState.idle

    private let model: ScheduleModel

    init() {
        model = ScheduleModel()
    }

    func fetchData(_ shouldReset: Bool = false) {
        if shouldReset {
            schedule.removeAll()
            date = ""
        }
        
        state = .loading
        Task {
            do {
                let response = try await model.getSchedule()
                try await Task.sleep(for: .seconds(1))
                schedule = response.schedule.map { .init(withResponse: $0) }
                date = response.date
                state = .done

            } catch {
                print(error.localizedDescription)
                state = .failed
            }
        }
    }
}
