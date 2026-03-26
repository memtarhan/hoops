//
//  GameInformationView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 20.01.2026.
//

import SwiftUI

struct GameInformationView: View {
    let data: GameDetailsModelData

    @EnvironmentObject var teamDetailsViewModel: TeamViewModel

    var body: some View {
        HStack(alignment: .center) {
            TeamDetailsNavigationLink(selectedId: data.awayTeamInformation.id) {
                VStack(alignment: .center) {
                    VStack(alignment: .center) {
                        TeamLogoLargeView(url: data.awayTeamInformation.logo)
                        if let totalScore = data.awayTeamInformation.totalScore {
                            Text(totalScore, format: .number)
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .foregroundStyle(.secondary)
                        }
                    }

                    HStack {
                        VStack(alignment: .center) {
                            Text(data.awayTeamInformation.name)
                                .font(.title3)
                            Text(data.awayTeamInformation.statsDescription)
                                .font(.headline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .frame(minWidth: 0, maxWidth: .infinity)
            }
            .environmentObject(teamDetailsViewModel)

            Image(systemName: "basketball.fill")
                .foregroundStyle(.indigo)
                .font(.title2)

            TeamDetailsNavigationLink(selectedId: data.homeTeamInformation.id) {
                VStack(alignment: .center) {
                    VStack(alignment: .center) {
                        TeamLogoLargeView(url: data.homeTeamInformation.logo)
                        if let totalScore = data.homeTeamInformation.totalScore {
                            Text(totalScore, format: .number)
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .foregroundStyle(.secondary)
                        }
                    }

                    HStack {
                        VStack(alignment: .center) {
                            Text(data.homeTeamInformation.name)
                                .font(.title3)
                            Text(data.homeTeamInformation.statsDescription)
                                .font(.headline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .frame(minWidth: 0, maxWidth: .infinity)
            }
            .environmentObject(teamDetailsViewModel)
        }
    }
}
