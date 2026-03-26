//
//  InjuriesOverviewView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 19.01.2026.
//

import SwiftUI

struct InjuryOverviewCardView: View {
    let injury: InjuryOverviewModelData

    var body: some View {
        HStack {
            PlayerHeadshotMediumView(url: injury.playerHeadshot)
                .background(Color.secondarySystemFill.opacity(0.5))
                .clipShape(Circle())
            VStack(alignment: .leading) {
                HStack {
                    Text(injury.playerName)
                        .font(.headline)

                    Text(injury.playerPosition)
                        .foregroundStyle(.secondary)

                    Text("#\(injury.playerNumber)")
                        .foregroundStyle(.secondary)
                }

                Text(injury.playerStatus)
                    .font(.headline)
                    .foregroundStyle(.red)
            }

            Spacer()
        }
        .padding(4)
    }
}

struct InjuriesOverviewView: View {
    let injuries: [InjuryOverviewModelData]

    var body: some View {
        VStack(alignment: .center) {
            Text("Injuries")
                .font(.headline)

            Seperator()

            ForEach(injuries) { injury in
                InjuryOverviewCardView(injury: injury)
            }

//            Button {
//            } label: {
//                Text("Team Injuries")
//                    .fontWeight(.medium)
//            }
//            .padding(4)
        }
        .cardView()
    }
}
