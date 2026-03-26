//
//  SegmentedView.swift
//  Hoops
//
//  Created by Mehmet Tarhan on 17.01.2026.
//

import SwiftUI

struct SegmentedView: View {
    let segments: [String]
    @Binding var selected: String
    
    @Namespace var name

    var body: some View {
        HStack(spacing: 0) {
            ForEach(segments, id: \.self) { segment in
                Button {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        selected = segment
                    }
                } label: {
                    VStack {
                        Text(segment)
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(selected == segment ? .accent : Color(uiColor: .systemGray))
                            .padding(4)
                        ZStack {
                            Capsule()
                                .fill(Color.clear)
                                .frame(height: 4)
                            if selected == segment {
                                Capsule()
                                    .fill(Color.accent)
                                    .frame(height: 4)
                                    .matchedGeometryEffect(id: "Tab", in: name)
                            }
                        }
                    }
                }
            }
        }
    }
}
