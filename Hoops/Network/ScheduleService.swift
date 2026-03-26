//
//  ScheduleService.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 12.01.2026.
//

import Foundation

protocol ScheduleService: Networkable {
    func getSchedule() async throws -> ScheduleResponse
}

struct ScheduleServiceImplemented: ScheduleService {
    func getSchedule() async throws -> ScheduleResponse {
        guard let url = URL.Schedule.get() else { throw NetworkError.invalidEndpoint }

        let (response, _): (ScheduleResponse?, Int?) = try await handleDataTask(urlSession, from: url)

        if let response {
            return response

        } else {
            throw NetworkError.failed
        }
    }
}
