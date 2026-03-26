//
//  GameLeadersView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 20.01.2026.
//

import SwiftUI

struct GameLeaderCardView: View {
    let data: GameLeaderModelData
    
    @EnvironmentObject var playerDetailsViewModel: PlayerViewModel

    var body: some View {
        HStack(alignment: .top) {
            PlayerDetailsNavigationLink(selectedId: data.awayPlayer.playerId) {
                VStack(alignment: .leading) {
                    HStack {
                        PlayerHeadshotMediumView(url: data.awayPlayer.playerHeadshot)
                            .background(.gray.opacity(0.2))
                            .clipped()
                            .clipShape(Circle())
                        Text(data.awayPlayer.statValue)
                            .font(.title)
                            .fontWeight(.medium)
                    }

                    VStack(alignment: .leading) {
                        HStack {
                            Text(data.awayPlayer.name)
                            Text(data.awayPlayer.playerNumber)
                                .foregroundStyle(.secondary)
                        }

                        Text(data.awayPlayer.statDetails)
                            .fontWeight(.thin)
                            .font(.caption)
                    }
                }
                .scaledToFit()
                .frame(minWidth: 0, maxWidth: .infinity)
            }
            .environmentObject(playerDetailsViewModel)

            Spacer()

            Text(data.description)
                .fontWeight(.medium)

            PlayerDetailsNavigationLink(selectedId: data.homePlayer.playerId) {
                VStack(alignment: .trailing) {
                    HStack {
                        Text(data.homePlayer.statValue)
                            .font(.title)
                            .fontWeight(.medium)

                        PlayerHeadshotMediumView(url: data.homePlayer.playerHeadshot)
                            .background(.gray.opacity(0.2))
                            .clipped()
                            .clipShape(Circle())
                    }

                    VStack(alignment: .trailing) {
                        HStack {
                            Text(data.homePlayer.name)
                            Text(data.homePlayer.playerNumber)
                                .foregroundStyle(.secondary)
                        }

                        Text(data.homePlayer.statDetails)
                            .fontWeight(.thin)
                            .font(.caption)
                    }
                }
                .scaledToFit()
                .frame(minWidth: 0, maxWidth: .infinity)
            }
            .environmentObject(playerDetailsViewModel)
        }
    }
}

struct GameLeadersView: View {
    let data: GameLeadersModelData

    @EnvironmentObject var playerDetailsViewModel: PlayerViewModel

    var body: some View {
        VStack(alignment: .leading) {
            Text("Game Leaders".uppercased())
                .font(.title3)
                .fontWeight(.medium)

            Seperator()
            
            HStack {
                HStack {
                    TeamLogoSmallView(url: data.awayTeamLogo)
                    Text(data.awayTeamName)
                        .font(.title2)
                        .fontWeight(.medium)
                }

                Spacer()

                HStack {
                    Text(data.homeTeamName)
                        .font(.title2)
                        .fontWeight(.medium)
                    TeamLogoSmallView(url: data.homeTeamLogo)
                }
            }

            Seperator()

            ForEach(data.leaders) { leader in
                GameLeaderCardView(data: leader)
                    .padding(.vertical)
                    .environmentObject(playerDetailsViewModel)
            }
        }
        .cardView()
    }
}
