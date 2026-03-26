//
//  StatLeadersView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 19.01.2026.
//

import SwiftUI

struct StatLeaderCardView: View {
    let stat: StatLeaderModelData

    var body: some View {
        HStack(alignment: .center) {
            PlayerHeadshotMediumView(url: stat.playerHeadshot)
                .background(Color.secondarySystemFill.opacity(0.5))
                .clipShape(Circle())
            VStack(alignment: .leading) {
                HStack {
                    Text(stat.playerName)
                        .font(.headline)
                    Text(stat.playerPosition)
                }

                Text(stat.statValue)
                    .font(.title3)
            }

            Spacer()

            Text(stat.statDescription)
                .font(.subheadline)
        }
    }
}

struct StatLeadersView: View {
    let stats: [StatLeaderModelData]

    var body: some View {
        VStack(alignment: .center) {
            HStack(alignment: .center) {
                Text("2025-26 Team Leaders")
                    .font(.headline)
            }

            VStack {
                Seperator()

                ForEach(stats) { stat in
                    StatLeaderCardView(stat: stat)
                }

//                Button {
//                } label: {
//                    Text("Full Team Statistics")
//                        .fontWeight(.medium)
//                }
//                .padding(4)
            }
        }
        .frame(minWidth: 0, maxWidth: .infinity)
        .cardView()
    }
}
