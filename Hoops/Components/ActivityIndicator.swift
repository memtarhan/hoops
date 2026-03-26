//
//  ActivityIndicator.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 19.01.2026.
//

import SwiftUI

struct RotatingDotsIndicatorView: View {
    let count: Int

    var body: some View {
        GeometryReader { geometry in
            ForEach(0 ..< count, id: \.self) { index in
                RotatingDotsIndicatorItemView(index: index, size: geometry.size)
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
        }
    }
}

struct RotatingDotsIndicatorItemView: View {
    let index: Int
    let size: CGSize

    @State private var scale: CGFloat = 0
    @State private var rotation: Double = 0

    var body: some View {
        let animation = Animation
            .timingCurve(0.5, 0.15 + Double(index) / 5, 0.25, 1, duration: 1.5)
            .repeatForever(autoreverses: false)

        return Image(systemName: "basketball.fill")
            .font(.title)
            .frame(width: size.width / 5, height: size.height / 5)
            .scaleEffect(scale)
            .offset(y: size.width / 10 - size.height / 2)
            .rotationEffect(.degrees(rotation))
            .onAppear {
                rotation = 0
                scale = (5 - CGFloat(index)) / 5
                withAnimation(animation) {
                    rotation = 360
                    scale = (1 + CGFloat(index)) / 5
                }
            }
    }
}

struct ActivityIndicatorModifier: AnimatableModifier {
    var isLoading: Bool

    init(isLoading: Bool, color: Color = .primary, lineWidth: CGFloat = 3) {
        self.isLoading = isLoading
    }

    var animatableData: Bool {
        get { isLoading }
        set { isLoading = newValue }
    }

    func body(content: Content) -> some View {
        ZStack {
            if isLoading {
                GeometryReader { geometry in
                    ZStack(alignment: .center) {
                        content
                            .disabled(self.isLoading)
                            .blur(radius: self.isLoading ? 1 : 0)

                        RotatingDotsIndicatorView(count: 3)
                            .frame(width: geometry.size.width / 2, height: geometry.size.width / 2)
                            .opacity(self.isLoading ? 1 : 0)
                            .position(x: geometry.frame(in: .local).midX, y: geometry.frame(in: .local).midY)

                        Text("Loading...")
                            .font(.title3)
                            .fontWeight(.semibold)
                    }
                }
            } else {
                content
            }
        }
    }
}

extension View {
    func loading(_ isLoading: Bool) -> some View {
        modifier(ActivityIndicatorModifier(isLoading: isLoading))
    }
}
