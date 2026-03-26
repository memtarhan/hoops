//
//  TeamInfoCardView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 19.01.2026.
//

import SwiftUI

struct TeamInfoCardView: View {
    var info: TeamInfoModelData

    var body: some View {
        VStack {
            TeamLogoLargeView(url: info.logo)
            Text(info.fullName)
                .font(.title)
                .fontWeight(.medium)

            VStack {
                Text(info.record)
                    .font(.title2)
                Text(info.seat)
                    .font(.title3)
            }
        }
        .padding(.bottom, 20)
    }
}
