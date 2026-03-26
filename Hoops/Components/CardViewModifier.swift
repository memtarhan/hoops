//
//  CardViewModifier.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 4.01.2026.
//

import SwiftUI

struct CardView: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(Layout.padding)
            .background(Color.systemBackground)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .shadow(color: .primary.opacity(0.1), radius: 12)
    }
}

extension View {
    func cardView() -> some View {
        modifier(CardView())
            .padding(.horizontal, Layout.padding)
            .padding(.vertical, 1)
    }
}
