//
//  ContentView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 15.10.2025.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var scoreboardViewModel: ScoreboardViewModel
    @EnvironmentObject var standingsViewModel: StandingsViewModel
    @EnvironmentObject var statsViewModel: StatsViewModel
    @EnvironmentObject var scheduleViewModel: ScheduleViewModel
    @EnvironmentObject var gameDetailsViewModel: GameDetailsViewModel
    @EnvironmentObject var teamDetailsViewModel: TeamViewModel
    @EnvironmentObject var playerViewModel: PlayerViewModel

    var body: some View {
        TabView {
            ScoreboardView()
                .tabItem {
                    Label("Scoreboard", systemImage: "gamecontroller.fill")
                }
                .environmentObject(scoreboardViewModel)
                .environmentObject(gameDetailsViewModel)
                .environmentObject(teamDetailsViewModel)
                .environmentObject(playerViewModel)

            ScheduleView()
                .tabItem {
                    Label("Schedule", systemImage: "calendar")
                }
                .environmentObject(scheduleViewModel)
                .environmentObject(gameDetailsViewModel)
                .environmentObject(teamDetailsViewModel)
                .environmentObject(playerViewModel)

            StandingsView()
                .tabItem {
                    Label("Standings", systemImage: "list.bullet")
                }
                .environmentObject(standingsViewModel)
                .environmentObject(gameDetailsViewModel)
                .environmentObject(teamDetailsViewModel)
                .environmentObject(playerViewModel)

            StatsView()
                .tabItem {
                    Label("Stats", systemImage: "chart.bar.doc.horizontal.fill")
                }
                .environmentObject(statsViewModel)
                .environmentObject(gameDetailsViewModel)
                .environmentObject(teamDetailsViewModel)
                .environmentObject(playerViewModel)
        }
    }
}
