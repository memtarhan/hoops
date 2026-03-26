//
//  GameDetailsView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 14.01.2026.
//

import SwiftUI

struct GameDetailsView: View {
    @EnvironmentObject var gameDetailsViewModel: GameDetailsViewModel
    @EnvironmentObject var playerDetailsViewModel: PlayerViewModel
    @EnvironmentObject var teamDetailsViewModel: TeamViewModel

    let gameId: String
    
    var body: some View {
        contentView
            .navigationTitle("Game Details")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                gameDetailsViewModel.fetchData(withId: gameId)
            }
    }

    @ViewBuilder
    private var contentView: some View {
        switch gameDetailsViewModel.state {
        case .idle:
            ViewStateIdleView()
        case .loading:
            ViewStateLoadingView()
        case .failed:
            ViewStateFailedView {
                gameDetailsViewModel.fetchData(withId: gameId)
            }
        case .done:
            ScrollView {
                if let gameDetails = gameDetailsViewModel.gameDetails {
                    GameInformationView(data: gameDetails)
                        .environmentObject(teamDetailsViewModel)
                    if let scoreboard = gameDetails.scoreboard {
                        GameScoreboardView(data: scoreboard)
                    }
                    GameLeadersView(data: gameDetails.gameLeaders)
                        .environmentObject(playerDetailsViewModel)
                    GameDetailsTeamStatsSection(data: gameDetails.teamStats)
                }
            }
            .background(Color.secondarySystemBackground)
        }
    }
}

#Preview {
    NavigationStack {
        GameDetailsView(gameId: "401810913")
            .environmentObject(GameDetailsViewModel())
            .environmentObject(PlayerViewModel())
            .environmentObject(TeamViewModel())
    }
}
