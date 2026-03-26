//
//  ScoreboardView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 6.01.2026.
//

import SwiftUI

struct ScoreboardView: View {
    @EnvironmentObject var viewModel: ScoreboardViewModel
    @EnvironmentObject var gameDetailsViewModel: GameDetailsViewModel
    @EnvironmentObject var playerDetailsViewModel: PlayerViewModel
    @EnvironmentObject var teamDetailsViewModel: TeamViewModel

    var body: some View {
        NavigationStack {
            contentView
                .navigationTitle(viewModel.date)
                .navigationBarTitleDisplayMode(.inline)
                .onViewDidLoad {
                    viewModel.fetchData()
                }
                .refreshable {
                    viewModel.fetchData(true)
                }
        }
    }

    @ViewBuilder
    private var contentView: some View {
        switch viewModel.state {
        case .idle:
            ViewStateIdleView()
        case .loading:
            ViewStateLoadingView()
        case .failed:
            ViewStateFailedView {
                viewModel.fetchData()
            }
        case .done:
            ScrollView {
                LazyVStack {
                    ForEach(viewModel.scoreboard) { scoreboard in
                        GameDetailsNavigationLink(selectedId: scoreboard.gameId) {
                            ScoreboardCardView(scoreboard: scoreboard)
                        }
                        .environmentObject(gameDetailsViewModel)
                        .environmentObject(playerDetailsViewModel)
                        .environmentObject(teamDetailsViewModel)
                    }
                }
            }
            .background(Color.secondarySystemBackground)
        }
    }
}

#Preview {
    ScoreboardView()
        .environmentObject(ScoreboardViewModel())
        .environmentObject(GameDetailsViewModel())
        .environmentObject(PlayerViewModel())
        .environmentObject(TeamViewModel())
}
