//
//  ScoreboardCardView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 17.01.2026.
//

import SwiftUI

struct ScoreboardCardView: View {
    let scoreboard: ScoreboardItemModelData

    var body: some View {
        if #available(iOS 17.0, *) {
            VStack(alignment: .leading) {
                HStack {
                    Spacer()
                    HStack(spacing: 0) {
                        ForEach(scoreboard.periodsDescriptions, id: \.self) { description in
                            Text(description)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .frame(width: 27)
                        }
                        Text("T")
                            .font(.title3)
                            .fontWeight(.heavy)
                            .frame(width: 45)
                    }
                }
                
                Seperator()
                
                ScoreboardTeamInfoView(side: scoreboard.away)
                
                ScoreboardTeamInfoView(side: scoreboard.home)
            }
            .textScale(.secondary)
            .cardView()
        } else {
            VStack(alignment: .leading) {
                HStack {
                    Spacer()
                    HStack(spacing: 0) {
                        ForEach(scoreboard.periodsDescriptions, id: \.self) { description in
                            Text(description)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .frame(width: 27)
                        }
                        Text("T")
                            .font(.title3)
                            .fontWeight(.heavy)
                            .frame(width: 45)
                    }
                }
                
                Seperator()
                
                ScoreboardTeamInfoView(side: scoreboard.away)
                
                ScoreboardTeamInfoView(side: scoreboard.home)
            }
            .cardView()
        }
    }
}
