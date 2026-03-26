//
//  StatsContainerView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 20.01.2026.
//

import SwiftUI

struct StatsContainerView: View {
    let data: StatItemsModelData
    @EnvironmentObject var playerViewModel: PlayerViewModel
    @EnvironmentObject var teamViewModel: TeamViewModel

    @Binding var selectedSegment: String

    var body: some View {
        VStack(alignment: .leading) {
            if selectedSegment == "OFFENSIVE" {
                StatLeadersCardView(stats: data.offensiveLeaders.stats, type: data.type)
                    .environmentObject(playerViewModel)
                    .environmentObject(teamViewModel)

            } else {
                StatLeadersCardView(stats: data.defensiveLeaders.stats, type: data.type)
                    .environmentObject(playerViewModel)
                    .environmentObject(teamViewModel)
            }
        }
        .animation(.easeInOut(duration: 0.5), value: selectedSegment)
    }
}
