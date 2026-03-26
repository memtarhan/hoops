//
//  ScoreboardTeamInfoView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 17.01.2026.
//

import SwiftUI

struct ScoreboardTeamInfoView: View {
    var side: ScoreboardSideModelData

    var body: some View {
        HStack(alignment: .center) {
            TeamLogoSmallView(url: side.team.logo)
            VStack(alignment: .leading) {
                Text(side.team.shortName)
                    .font(.headline)
                Text(side.record.recordDescription)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            HStack(spacing: 0) {
                ForEach(side.scoresPerPeriods.indices, id: \.self) { index in
                    Text(side.scoresPerPeriods[index], format: .number)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .frame(width: 27)
                }

                Text(side.totalScore, format: .number)
                    .font(.title3)
                    .fontWeight(.heavy)
                    .frame(width: 45)
            }
        }
    }
}
