//
//  ScheduleItemView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 17.01.2026.
//

import SwiftUI

struct ScheduleItemView: View {
    let data: ScheduleItemModelData

    @EnvironmentObject var teamDetailsViewModel: TeamViewModel
    @EnvironmentObject var gameDetailsViewModel: GameDetailsViewModel
    @EnvironmentObject var playerDetailsViewModel: PlayerViewModel

    var body: some View {
        VStack {
            HStack {
                TeamDetailsNavigationLink(selectedId: data.awayTeamName) {
                    TeamWithLogoView(name: data.awayTeamName, logo: data.awayTeamLogo)
                }
                .environmentObject(teamDetailsViewModel)

                Spacer()

                HStack {
                    Text("@")
                        .fontWeight(.semibold)
                        .foregroundStyle(.secondary)

                    TeamDetailsNavigationLink(selectedId: data.awayTeamName) {
                        TeamWithLogoView(name: data.homeTeamName, logo: data.homeTeamLogo)
                    }
                    .environmentObject(teamDetailsViewModel)
                }
            }
            .padding(.horizontal, 4)

            if let resultDescription = data.resultDescription {
                Seperator()

                HStack {
                    VStack(alignment: .leading) {
                        Text("RESULT")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text(resultDescription)
                            .font(.title3)
                            .fontWeight(.medium)
                    }
                    .padding(4)

                    Spacer()
                }
            }

            if !data.leaders.isEmpty {
                Seperator()
                ForEach(data.leaders) { leader in
                    gameLeaderView(leader)
                }
            }

            if let date = data.date {
                Seperator()

                HStack {
                    VStack(alignment: .leading) {
                        Text("DATE")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text(date)
                            .font(.title2)
                            .fontWeight(.medium)
                    }
                    .padding(4)

                    Spacer()
                }
            }

            if let broadcast = data.broadcast {
                Seperator()

                HStack {
                    VStack(alignment: .leading) {
                        Text("TV")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text(broadcast)
                            .font(.title2)
                            .fontWeight(.medium)
                    }
                    .padding(4)

                    Spacer()
                }
            }
        }
        .cardView()
    }

    @ViewBuilder
    private func gameLeaderView(_ leader: ScheduleGameLeaderModelData) -> some View {
        VStack(spacing: 0) {
            HStack {
                Text(leader.status)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Spacer()
            }

            PlayerDetailsNavigationLink(selectedId: leader.playerId) {
                HStack {
                    PlayerHeadshotSmallView(url: leader.playerHeadshot)
                    Text(leader.playerName)

                    Spacer()

                    Text(leader.statDescription)
                        .font(.title3)
                        .fontWeight(.medium)
                }
            }
            .environmentObject(playerDetailsViewModel)
        }
        .padding(.vertical, 4)
    }
}
