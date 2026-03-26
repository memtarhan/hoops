//
//  StatsView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 13.01.2026.
//

import SwiftUI

struct StatsView: View {
    @EnvironmentObject var viewModel: StatsViewModel
    @EnvironmentObject var gameDetailsViewModel: GameDetailsViewModel
    @EnvironmentObject var playerViewModel: PlayerViewModel
    @EnvironmentObject var teamViewModel: TeamViewModel

    var body: some View {
        NavigationStack {
            contentView
                .navigationTitle(viewModel.selectedStatType.title)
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
            VStack {
                SegmentedView(segments: viewModel.segments, selected: $viewModel.selectedSegment)

                ScrollView {
                    if viewModel.selectedStatType == .players,
                       let players = viewModel.players {
                        StatsContainerView(data: players, selectedSegment: $viewModel.selectedSegment)
                            .environmentObject(playerViewModel)
                            .environmentObject(teamViewModel)

                    } else if viewModel.selectedStatType == .teams,
                              let teams = viewModel.teams {
                        StatsContainerView(data: teams, selectedSegment: $viewModel.selectedSegment)
                            .environmentObject(playerViewModel)
                            .environmentObject(teamViewModel)
                    }
                }
            }
            .background(Color.secondarySystemBackground)
            .animation(.easeInOut(duration: 0.7), value: viewModel.selectedStatType)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        viewModel.selectedStatType = viewModel.selectedStatType.toggle()
                    } label: {
                        Image(systemName: "arrow.trianglehead.clockwise")
                    }
                }
            }
        }
    }
}

#Preview {
    StatsView()
        .environmentObject(StatsViewModel())
        .environmentObject(GameDetailsViewModel())
        .environmentObject(PlayerViewModel())
        .environmentObject(TeamViewModel())
}
