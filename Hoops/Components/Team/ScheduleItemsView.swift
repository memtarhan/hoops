//
//  ScheduleItemsView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 19.01.2026.
//

import SwiftUI

struct ScheduleItemCardView: View {
    var scheduleItem: ScheduleItemOverviewModelData

    var body: some View {
        HStack(alignment: .center) {
            HStack {
                Text(scheduleItem.vsAt)
                    .font(.headline)
                TeamLogoSmallView(url: scheduleItem.opponentLogo)
                Text(scheduleItem.opponentName)
                    .font(.caption)
                    .fontWeight(.semibold)
            }

            Spacer()

            if let result = scheduleItem.result,
               let score = scheduleItem.score {
                HStack {
                    Spacer()

                    Text(result)
                        .foregroundStyle(result == "W" ? .green : .red)
                        .font(.headline)

                    Text(score)
                        .font(.subheadline)
                        .frame(width: 64)
//                        .background(.yellow)
                        .multilineTextAlignment(.trailing)
                }
            }

            if let date = scheduleItem.date,
               let time = scheduleItem.time {
                VStack(alignment: .trailing) {
                    Text(date)
                        .font(.subheadline)
                    Text(time)
                        .font(.subheadline)
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 2)
    }
}

struct ScheduleItemsView: View {
    var schedule: ScheduleOverviewModelData

    var body: some View {
        VStack(alignment: .center) {
            Text(schedule.title)
                .font(.headline)

            Seperator()

            Text(schedule.subtitle.uppercased())
                .font(.headline)
                .foregroundStyle(.secondary)

            Seperator()

            ForEach(schedule.games) { item in
                ScheduleItemCardView(scheduleItem: item)
            }

//            Button {
//            } label: {
//                Text("Full Schedule")
//                    .fontWeight(.medium)
//            }
//            .padding(4)
        }
        .cardView()
    }
}
