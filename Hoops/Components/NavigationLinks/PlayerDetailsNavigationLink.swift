//
//  PlayerDetailsNavigationLink.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 19.01.2026.
//

import SwiftUI

struct PlayerDetailsNavigationLink<Label: View>: View {
    @EnvironmentObject var viewModel: PlayerViewModel

    let selectedId: String
    let label: Label

    init(selectedId: String, @ViewBuilder label: () -> Label) {
        self.selectedId = selectedId
        self.label = label()
    }

    var body: some View {
        NavigationLink(
            destination: NavigationStack {
                PlayerView(playerId: selectedId)
                    .environmentObject(viewModel)
            }
            .navigationBarHidden(false),
            label: {
                label
            })
            .buttonStyle(.plain)
    }
}
