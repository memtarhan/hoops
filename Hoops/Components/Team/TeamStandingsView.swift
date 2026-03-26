//
//  TeamStandingsView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 21.01.2026.
//

import SwiftUI

struct TeamStandingsView: View {
    let data: TeamShortStandingsModelData

    var body: some View {
        VStack {
            Text(data.title)
                .font(.headline)

            Seperator()

            createRow(data.headers)
                .fontWeight(.semibold)
                .foregroundStyle(.primary.opacity(0.7))

            Seperator()

            VStack(spacing: 4) {
                ForEach(data.standings, id: \.self) { standings in
                    createRow(standings)
                        .font(.subheadline)
                }
            }
        }
        .frame(minWidth: 0, maxWidth: .infinity)
        .cardView()
    }

    @ViewBuilder
    private func createRow(_ data: [String]) -> some View {
        HStack(spacing: 0) {
            Text(data[0].uppercased())
            Spacer()
            ForEach(data[1 ..< data.count], id: \.self) { header in
                Text(header)
                    .frame(width: 45)
            }
        }
    }
}
