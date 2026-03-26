//
//  TeamWithLogoView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 17.01.2026.
//

import SwiftUI

struct TeamWithLogoView: View {
    let name: String
    let logo: URL?

    var body: some View {
        HStack(alignment: .center) {
            TeamLogoSmallView(url: logo)
            Text(name)
                .font(.headline)
        }
    }
}
