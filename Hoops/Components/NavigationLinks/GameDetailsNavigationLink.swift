//
//  TeamNavigationLink.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 17.01.2026.
//

import SwiftUI

struct GameDetailsNavigationLink<Label: View>: View {
    @EnvironmentObject var viewModel: GameDetailsViewModel
    @EnvironmentObject var playerDetailsViewModel: PlayerViewModel
    @EnvironmentObject var teamDetailsViewModel: TeamViewModel
    
    let selectedId: String
    let label: Label

    init(selectedId: String, @ViewBuilder label: () -> Label) {
        self.selectedId = selectedId
        self.label = label()
    }

    var body: some View {
        NavigationLink(
            destination: NavigationStack {
                GameDetailsView(gameId: selectedId)
                    .environmentObject(viewModel)
                    .environmentObject(playerDetailsViewModel)
                    .environmentObject(teamDetailsViewModel)
            }
            .navigationBarHidden(false),
            label: {
                label
            })
        .buttonStyle(.plain)
    }
}
