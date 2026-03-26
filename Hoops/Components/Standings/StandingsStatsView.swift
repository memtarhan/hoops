//
//  StandingsStatsView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 20.01.2026.
//

import SwiftUI

struct StandingsStatItemView: View {
    let data: StandingStatsModelData

    var body: some View {
        Text(data.value)
            .frame(width: Layout.StandingsLayoutConstants.cellWidth, height: Layout.StandingsLayoutConstants.rowHeight)
    }
}

struct StandingsStatsContainerView: View {
    let data: [StandingStatsModelData]

    var body: some View {
        HStack {
            ForEach(data) { stats in
                StandingsStatItemView(data: stats)
            }
        }
    }
}

struct StandingsStatsView: View {
    let standings: [StandingItemModelData]

    var body: some View {
        VStack {
            ScrollView(.horizontal) {
                HStack {
                    ForEach(standings[0].stats) { stats in
                        Text(stats.title.rawValue.uppercased())
                            .frame(width: Layout.StandingsLayoutConstants.cellWidth, height: Layout.StandingsLayoutConstants.rowHeight)
                    }
                }
                
                Seperator()
                
                ForEach(standings) { standing in
                    StandingsStatsContainerView(data: standing.stats)
                    Divider()
                        .overlay(.secondary)
                }
            }
        }
    }
}
