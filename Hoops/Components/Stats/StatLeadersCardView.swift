//
//  StatLeadersCardView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 20.01.2026.
//

import SwiftUI

struct StatLeadersIndividualView: View {
    var stats: StatItemOverviewModelData
    let type: LeagueStatType

    @EnvironmentObject var playerViewModel: PlayerViewModel
    @EnvironmentObject var teamViewModel: TeamViewModel

    var body: some View {
        VStack {
            HStack {
                Text(stats.description.uppercased())
                Spacer()
                Text(stats.title.uppercased())
            }

            Seperator()

            VStack {
                ForEach(stats.items) { item in
                    StatsItemOverviewView(data: item, type: type)
                        .environmentObject(playerViewModel)
                        .environmentObject(teamViewModel)
                }
            }
        }
        .cardView()
    }
}

struct StatLeadersCardView: View {
    let stats: [StatItemOverviewModelData]
    let type: LeagueStatType

    @EnvironmentObject var playerViewModel: PlayerViewModel
    @EnvironmentObject var teamViewModel: TeamViewModel

    var body: some View {
        VStack {
            ForEach(stats) { statsItem in
                StatLeadersIndividualView(stats: statsItem, type: type)
                    .environmentObject(playerViewModel)
                    .environmentObject(teamViewModel)
            }
        }
    }
}
