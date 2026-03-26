//
//  TeamView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 3.01.2026.
//

import SwiftUI

struct TeamView: View {
    @EnvironmentObject var viewModel: TeamViewModel

    let teamId: String

    var body: some View {
        contentView
            .navigationTitle("Team Details")
            .navigationBarTitleDisplayMode(.inline)
            .onViewDidLoad {
                viewModel.fetchData(withId: teamId)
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
                viewModel.fetchData(withId: teamId)
            }
        case .done:
            ScrollView {
                VStack {
                    if let team = viewModel.team {
                        TeamInfoCardView(info: team.info)
                        StatLeadersView(stats: team.statLeaders)
                        ScheduleItemsView(schedule: team.schedule)
                        TeamStandingsView(data: team.standings)
                        
                        if !team.injuries.isEmpty {
                            InjuriesOverviewView(injuries: team.injuries)
                        }
                    }
                }
            }
            .background(Color.secondarySystemBackground)
        }
    }
}

#Preview {
    TeamView(teamId: "hou")
        .environmentObject(TeamViewModel())
}
