//
//  Line.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 20.01.2026.
//

import SwiftUI

struct Line: Shape {
    var y2: CGFloat = 0.0
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: 0))
        path.addLine(to: CGPoint(x: rect.width, y: y2))
        return path
    }
}

struct Seperator: View {
    var body: some View {
        Line()
            .stroke(style: StrokeStyle(lineWidth: 1, dash: [3]))
            .foregroundStyle(.secondary)
            .frame(height: 1)
    }
}

#Preview {
    VStack {
        Spacer()

        Seperator()

        Spacer()
    }
}
