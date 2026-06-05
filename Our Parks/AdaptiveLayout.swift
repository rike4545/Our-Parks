//
//  AdaptiveLayout.swift
//  Our Parks
//
//  Created by Codex on 4/8/26.
//

import SwiftUI

enum AppTab: Hashable {
    case home
    case parks
    case planner
    case discounts
}

struct CenteredContent<Content: View>: View {
    let maxWidth: CGFloat
    @ViewBuilder let content: () -> Content

    init(maxWidth: CGFloat, @ViewBuilder content: @escaping () -> Content) {
        self.maxWidth = maxWidth
        self.content = content
    }

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            Spacer(minLength: 0)
            content()
                .frame(maxWidth: maxWidth, alignment: .leading)
            Spacer(minLength: 0)
        }
        .frame(maxWidth: .infinity, alignment: .top)
    }
}
