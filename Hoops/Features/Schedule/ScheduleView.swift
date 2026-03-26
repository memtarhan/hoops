//
//  ScheduleView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 12.01.2026.
//

import SwiftUI

struct ScheduleView: View {
    @EnvironmentObject var viewModel: ScheduleViewModel
    @EnvironmentObject var gameDetailsViewModel: GameDetailsViewModel
    @EnvironmentObject var teamDetailsViewModel: TeamViewModel
    @EnvironmentObject var playerDetailsViewModel: PlayerViewModel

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
                    ForEach(viewModel.schedule) { scheduleItem in
                        GameDetailsNavigationLink(selectedId: scheduleItem.gameId) {
                            ScheduleItemView(data: scheduleItem)
                                .environmentObject(teamDetailsViewModel)
                                .environmentObject(gameDetailsViewModel)
                                .environmentObject(playerDetailsViewModel)
                        }
                        .environmentObject(gameDetailsViewModel)
                    }
                }
            }
            .background(Color.secondarySystemBackground)
        }
    }
}

#Preview {
    ScheduleView()
        .environmentObject(ScheduleViewModel())
        .environmentObject(GameDetailsViewModel())
        .environmentObject(TeamViewModel())
        .environmentObject(PlayerViewModel())
}
