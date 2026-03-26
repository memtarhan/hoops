//
//  ViewStateFailedView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 20.01.2026.
//

import SwiftUI

struct ViewStateFailedView: View {
    var onTryAgain: (() -> Void)?

    var body: some View {
        VStack {
            Spacer()

            Text("Failed to load content")
                .font(.largeTitle)
                .fontWeight(.medium)
                .foregroundStyle(.secondary)

            Text("We encountered some issues")
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)

            Button {
                onTryAgain?()
            } label: {
                Text("Try again")
                    .padding(.horizontal)
                    .frame(minWidth: 0, maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .padding(.horizontal, 32)

            Spacer()
        }
    }
}

#Preview {
    ViewStateFailedView(onTryAgain: nil)
}
