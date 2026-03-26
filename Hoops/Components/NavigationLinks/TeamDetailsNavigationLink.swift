//
//  TeamDetailsNavigationLink.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 17.01.2026.
//

import SwiftUI

struct TeamDetailsNavigationLink<Label: View>: View {
    @EnvironmentObject var viewModel: TeamViewModel

    let selectedId: String
    let label: Label

    init(selectedId: String, @ViewBuilder label: () -> Label) {
        self.selectedId = selectedId
        self.label = label()
    }

    var body: some View {
        NavigationLink(
            destination: NavigationStack {
                TeamView(teamId: selectedId)
                    .environmentObject(viewModel)
            }
            .navigationBarHidden(false),
            label: {
                label
            })
            .buttonStyle(.plain)
    }
}
