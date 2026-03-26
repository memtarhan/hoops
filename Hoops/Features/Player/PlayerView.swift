//
//  PlayerView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 19.01.2026.
//

import SwiftUI

struct PlayerView: View {
    @EnvironmentObject var viewModel: PlayerViewModel

    let playerId: String

    var body: some View {
        contentView
            .navigationTitle("Player Details")
            .navigationBarTitleDisplayMode(.inline)
            .onViewDidLoad {
                viewModel.fetchData(withId: playerId)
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
                viewModel.fetchData(withId: playerId)
            }
        case .done:
            ScrollView {
                if let player = viewModel.player {
                    PlayerHeaderView(data: player.info)
                    PlayerStatsView(data: player.stats)
                        .cardView()
                    PlayerDetailsView(data: player.details)
                        .cardView()
                }
            }
            .background(Color.secondarySystemBackground)
        }
    }
}

#Preview {
    PlayerView(playerId: "playerId")
        .environmentObject(PlayerViewModel())
}
