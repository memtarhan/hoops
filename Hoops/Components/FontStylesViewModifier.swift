//
//  FontStylesViewModifier.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 4.01.2026.
//

import SwiftUI

struct LargeTitleStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.largeTitle)
            .fontWeight(.semibold)
    }
}

struct MediumTitleStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.title3)
            .fontWeight(.medium)
    }
}

struct SmallTitleStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.headline)
            .fontWeight(.medium)
    }
}

struct ExtraSmallTitleStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.subheadline)
            .fontWeight(.medium)
    }
}

struct LargeBodyStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.title3)
            .fontWeight(.medium)
    }
}

struct SmallBodyStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.subheadline)
            .fontWeight(.medium)
    }
}

struct ExtraLargeLightStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.title)
            .fontWeight(.light)
    }
}

extension View {
    func largeTitle() -> some View {
        modifier(LargeTitleStyle())
    }
    
    func mediumTitle() -> some View {
        modifier(MediumTitleStyle())
    }

    func smallTitle() -> some View {
        modifier(SmallTitleStyle())
    }

    func extraSmallTitle() -> some View {
        modifier(ExtraSmallTitleStyle())
    }

    func largeBody() -> some View {
        modifier(LargeBodyStyle())
    }

    func smallBody() -> some View {
        modifier(SmallBodyStyle())
    }

    func extraLargeLight() -> some View {
        modifier(ExtraLargeLightStyle())
    }
}
