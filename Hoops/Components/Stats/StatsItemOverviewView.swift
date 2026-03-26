//
//  StatsItemOverviewView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 20.01.2026.
//

import SwiftUI

struct StatsItemOverviewView: View {
    let data: StatItemDetailModelData
    let type: LeagueStatType

    @EnvironmentObject var playerViewModel: PlayerViewModel
    @EnvironmentObject var teamViewModel: TeamViewModel

    var body: some View {
        if type == .players {
            playerSection
        } else {
            teamSection
        }
    }

    @ViewBuilder
    private var playerSection: some View {
        PlayerDetailsNavigationLink(selectedId: data.id) {
            HStack(spacing: 4) {
                Text(data.rank, format: .number)
                    .font(.headline)
                    .foregroundStyle(.secondary)

                PlayerHeadshotSmallView(url: data.photo)

                Text(data.title)
                    .font(.callout)

                Text(data.description)
                    .font(.headline)
                    .foregroundStyle(.secondary)

                Spacer()

                Text(data.statDescription)
            }
        }
        .environmentObject(playerViewModel)
    }

    @ViewBuilder
    private var teamSection: some View {
        TeamDetailsNavigationLink(selectedId: data.id) {
            HStack(spacing: 4) {
                Text(data.rank, format: .number)
                    .font(.headline)
                    .foregroundStyle(.secondary)

                PlayerHeadshotSmallView(url: data.photo)

                Text(data.title)
                    .font(.callout)

                Text(data.description)
                    .font(.headline)
                    .foregroundStyle(.secondary)

                Spacer()

                Text(data.statDescription)
            }
        }
        .environmentObject(teamViewModel)
    }
}
