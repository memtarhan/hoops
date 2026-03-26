//
//  GameScoreboardView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 20.01.2026.
//

import SwiftUI

struct GameScoreboardView: View {
    let data: GameScoreboardModelData

    var body: some View {
        VStack(alignment: .center) {
            Text(data.status)
                .font(.title3)
                .fontWeight(.medium)

            VStack(spacing: 0) {
                HStack {
                    Text("")
                        .frame(width: Layout.GameLayoutConstants.cellWidth * 2)

                    ForEach(data.periodsDescriptions, id: \.self) { period in
                        Text(period)
                            .frame(width: Layout.GameLayoutConstants.cellWidth)
                    }

                    Text("T")
                        .frame(width: Layout.GameLayoutConstants.cellWidth)
                        .fontWeight(.semibold)
                }
                .padding(.vertical, 4)

                Seperator()

                HStack {
                    Text(data.awayTeam.indicator)
                        .font(.headline)
                        .frame(width: Layout.GameLayoutConstants.cellWidth * 2)
                        .multilineTextAlignment(.trailing)

                    ForEach(data.awayTeam.scores, id: \.self) { score in
                        Text(score, format: .number)
                            .frame(width: Layout.GameLayoutConstants.cellWidth)
                    }

                    Text(data.awayTeam.totalScore, format: .number)
                        .frame(width: Layout.GameLayoutConstants.cellWidth)
                        .fontWeight(.semibold)
                }
                .padding(.vertical, 4)

                HStack {
                    Text(data.homeTeam.indicator)
                        .font(.headline)
                        .frame(width: Layout.GameLayoutConstants.cellWidth * 2)
                        .multilineTextAlignment(.trailing)

                    ForEach(data.homeTeam.scores, id: \.self) { score in
                        Text(score, format: .number)
                            .frame(width: Layout.GameLayoutConstants.cellWidth)
                    }

                    Text(data.homeTeam.totalScore, format: .number)
                        .frame(width: Layout.GameLayoutConstants.cellWidth)
                        .fontWeight(.semibold)
                }
                .padding(.vertical, 4)
            }
        }
        .cardView()
    }
}
