//
//  PlayerHeaderView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 19.01.2026.
//

import SwiftUI

struct PlayerHeaderView: View {
    let data: PlayerInfoModelData

    var body: some View {
        VStack(alignment: .center) {
            PlayerHeadshotLargeView(url: data.headshot)
            VStack(alignment: .center, spacing: 0) {
                Text(data.name)
                    .font(.title)
                    .fontWeight(.semibold)

                HStack(alignment: .center) {
                    HStack(alignment: .center) {
                        TeamLogoSmallView(url: data.teamLogo)
                        Text(data.teamName)
                            .fontWeight(.medium)
                    }

                    Image(systemName: "dot.circle")
                        .font(.caption2)

                    Text(data.number)
                        .fontWeight(.medium)

                    Image(systemName: "dot.circle")
                        .font(.caption2)

                    Text(data.position)
                        .fontWeight(.medium)
                }
            }
        }
    }
}

struct PlayerDetailsView: View {
    let data: PlayerDetailsModelData

    var body: some View {
        VStack(spacing: 12) {
            Text("PLAYER DETAILS")
                .padding(Layout.padding)
            
            Seperator()
            
            playerDetailItemView(title: "HT/WT", value: data.heightWeightDescription)
            playerDetailItemView(title: "BIRTHDATE", value: data.birthDateDescription)
            playerDetailItemView(title: "DRAFT INFO", value: data.draftInfo)
            
            if let experience = data.experience {
                playerDetailItemView(title: "EXPERIENCE", value: experience)
            }

            Seperator()

            HStack {
                Text("STATUS")
                Spacer()
                Circle()
                    .fill(data.status == "OUT" ? Color.red : Color.green)
                    .frame(width: 12)
                Text(data.status)
                    .fontWeight(.semibold)
            }
            .padding(Layout.padding)
        }
    }

    @ViewBuilder
    private func playerDetailItemView(title: String, value: String) -> some View {
        HStack {
            Text(title)
            Spacer()
            Text(value)
                .fontWeight(.semibold)
        }
        .padding(.horizontal, Layout.horizontalPadding)
    }
}

struct PlayerStatsView: View {
    let data: PlayerStatsModelData

    var body: some View {
        VStack {
            Text(data.title)
                .padding(Layout.padding)
            
            Seperator()
            
            HStack {
                ForEach(data.stats) { stats in
                    VStack {
                        Text(stats.label)
                            .font(.headline)
                            .foregroundStyle(.secondary)
                        Text(stats.value)
                            .font(.title)
                            .fontWeight(.medium)
                        Text(stats.position)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .frame(minWidth: 0, maxWidth: .infinity)
                }
            }
        }
    }
}
