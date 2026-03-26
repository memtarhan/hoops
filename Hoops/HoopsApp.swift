//
//  HoopsApp.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 15.10.2025.
//

import SwiftUI

@main
struct HoopsApp: App {
    @StateObject var scoreboardViewModel = ScoreboardViewModel()
    @StateObject var standingsViewModel = StandingsViewModel()
    @StateObject var scheduleViewModel = ScheduleViewModel()
    @StateObject var statsViewModel = StatsViewModel()
    @StateObject var gameDetailsViewModel = GameDetailsViewModel()
    @StateObject var teamDetailsViewModel = TeamViewModel()
    @StateObject var playerDetailsViewModel = PlayerViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(scoreboardViewModel)
                .environmentObject(scheduleViewModel)
                .environmentObject(standingsViewModel)
                .environmentObject(statsViewModel)
                .environmentObject(gameDetailsViewModel)
                .environmentObject(teamDetailsViewModel)
                .environmentObject(playerDetailsViewModel)

                .preferredColorScheme(.light)
        }
    }
}
