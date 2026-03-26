//
//  StandingConferenceView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 20.01.2026.
//

import SwiftUI

struct StandingConferenceView: View {
    let data: StandingsModelData

    @EnvironmentObject var teamDetailsViewModel: TeamViewModel

    var body: some View {
        VStack {
            ScrollView {
                HStack(alignment: .center, spacing: 0) {
                    StandingTeamsView(title: data.title, standings: data.standings)
                        .environmentObject(teamDetailsViewModel)

                    StandingsStatsView(standings: data.standings)
                }
            }
        }
    }
}
