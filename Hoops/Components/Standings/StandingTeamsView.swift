//
//  StandingTeamsView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 20.01.2026.
//

import SwiftUI

struct StandingTeamSectionView: View {
    let data: StandingTeamModelData

    @EnvironmentObject var teamDetailsViewModel: TeamViewModel

    var body: some View {
        TeamDetailsNavigationLink(selectedId: data.id) {
            HStack(alignment: .center) {
                Text(data.seat, format: .number)
                    .fontWeight(.ultraLight)
                    .font(.title2)
                    .frame(width: 24)
                TeamLogoSmallView(url: data.logo)
                    .frame(width: 36, height: 36)
                Text(data.name)
                    .font(.subheadline)
            }
        }
        .environmentObject(teamDetailsViewModel)
    }
}

struct StandingItemSectionView: View {
    var data: StandingItemModelData

    @EnvironmentObject var teamDetailsViewModel: TeamViewModel

    var body: some View {
        StandingTeamSectionView(data: data.team)
            .environmentObject(teamDetailsViewModel)
    }
}

struct StandingTeamsView: View {
    let title: String
    let standings: [StandingItemModelData]

    @EnvironmentObject var teamDetailsViewModel: TeamViewModel

    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(title)
                    .padding(.leading)
                    .font(.headline)
                    .frame(height: Layout.StandingsLayoutConstants.rowHeight)
            }
            
            Seperator()
            
            ForEach(standings) { standings in
                StandingItemSectionView(data: standings)
                    .frame(height: Layout.StandingsLayoutConstants.rowHeight)
                    .environmentObject(teamDetailsViewModel)
                
                Divider()
                    .overlay(.secondary)
            }
        }
    }
}
