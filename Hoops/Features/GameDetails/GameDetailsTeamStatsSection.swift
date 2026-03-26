//
//  GameDetailsTeamStatsSection.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 17.01.2026.
//

import SwiftUI

struct LinearProgressView<Shape: SwiftUI.Shape>: View {
    var value: Double
    var colors: [Color]
    var shape: Shape

    var body: some View {
        shape.fill(colors[1])
            .overlay(alignment: .leading) {
                GeometryReader { proxy in
                    shape.fill(colors[0])
                        .frame(width: proxy.size.width * value)
                }
            }
            .clipShape(shape)
    }
}

extension LinearProgressView where Shape == Capsule {
    init(value: Double, colors: [Color], shape: Shape = Capsule()) {
        self.value = value
        self.colors = colors
        self.shape = shape
    }
}

struct GameDetailsTeamStatsPercentageView: View {
    let colors: [Color]
    let percentages: [Double]

    var body: some View {
        HStack {
            LinearProgressView(value: percentages[0], colors: [colors[0], Color(hex: "EDEEF0")])
            LinearProgressView(value: percentages[1], colors: [Color(hex: "EDEEF0"), colors[1]])
        }
    }
}

struct GameDetailsTeamStatsTotalView: View {
    let colors: [Color]
    let percentages: [Double]

    var body: some View {
        LinearProgressView(value: percentages[0], colors: colors)
    }
}

struct GameDetailsTeamStatsItemView: View {
    let data: GameTeamsStatModelData
    let colors: [Color]

    var body: some View {
        VStack {
            HStack(alignment: .center) {
                HStack(alignment: .firstTextBaseline, spacing: 2) {
                    if let total = data.awayTeam.total {
                        Text(total, format: .number)
                            .font(.title2)
                            .fontWeight(.semibold)

                    } else {
                        Text(data.awayTeam.percentage, format: .number)
                            .font(.title2)
                            .fontWeight(.semibold)
                    }

                    if let made = data.awayTeam.madeAttempts,
                       let total = data.awayTeam.totalAttempts {
                        Text("(\(made)-\(total))")
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer()

                Text(data.description)
                    .fontWeight(.semibold)

                Spacer()

                HStack(alignment: .firstTextBaseline, spacing: 2) {
                    if let made = data.homeTeam.madeAttempts,
                       let total = data.homeTeam.totalAttempts {
                        Text("(\(made)-\(total))")
                            .foregroundStyle(.secondary)
                    }

                    if let total = data.homeTeam.total {
                        Text(total, format: .number)
                            .font(.title2)
                            .fontWeight(.semibold)

                    } else {
                        Text(data.homeTeam.percentage, format: .number)
                            .font(.title2)
                            .fontWeight(.semibold)
                    }
                }
            }

            if data.type == .percentage {
                GameDetailsTeamStatsPercentageView(colors: colors, percentages: [data.awayTeam.percentageValue, data.homeTeam.percentageValue])

            } else {
                GameDetailsTeamStatsTotalView(colors: colors, percentages: [data.awayTeam.percentageValue, data.homeTeam.percentageValue])
            }
        }
        .padding(.vertical)
    }
}

struct GameDetailsTeamStatsSection: View {
    let data: GameDetailsTeamStatsModelData

    var body: some View {
        VStack(alignment: .leading) {
            Text("Team Stats".uppercased())
                .font(.title3)
                .fontWeight(.medium)

            Seperator()

            headerView

            Seperator()

            ForEach(data.stats) { stats in
                GameDetailsTeamStatsItemView(data: stats, colors: [Color(hex: data.awayTeam.color), Color(hex: data.homeTeam.color)])
            }
        }
        .cardView()
    }

    @ViewBuilder
    private var headerView: some View {
        HStack {
            HStack {
                TeamLogoSmallView(url: data.awayTeam.logo)
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(hex: data.awayTeam.color))
                    .frame(width: 18, height: 18)
                Text(data.awayTeam.name)
                    .fontWeight(.thin)
            }
            .frame(minWidth: 0, maxWidth: .infinity)

            Spacer()

            HStack {
                Text(data.homeTeam.name)
                    .fontWeight(.thin)
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(hex: data.homeTeam.color))
                    .frame(width: 18, height: 18)
                TeamLogoSmallView(url: data.homeTeam.logo)
            }
            .frame(minWidth: 0, maxWidth: .infinity)
        }
    }
}
