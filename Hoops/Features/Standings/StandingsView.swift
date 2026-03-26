//
//  StandingsView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 12.01.2026.
//

import SwiftUI

struct StandingsView: View {
    @EnvironmentObject var viewModel: StandingsViewModel
    @EnvironmentObject var teamDetailsViewModel: TeamViewModel

    var body: some View {
        NavigationStack {
            contentView
                .navigationTitle("Standings")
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

                if viewModel.selectedSegment == "EASTERN" {
                    StandingConferenceView(data: viewModel.standings[0])
                        .environmentObject(teamDetailsViewModel)

                } else {
                    StandingConferenceView(data: viewModel.standings[1])
                        .environmentObject(teamDetailsViewModel)
                }
            }
            .background(Color.secondarySystemBackground)
            .animation(.easeInOut(duration: 0.5), value: viewModel.selectedSegment)
        }
    }
}

#Preview {
    StandingsView()
        .environmentObject(StandingsViewModel())
        .environmentObject(TeamViewModel())
}
