//
//  LearninGenericAndViewBuilder.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/23/26.
//

import SwiftUI

struct YellowCard<T: View>: View {
    let content: () -> T

    var body: some View {
        content()
            .padding()               // space inside the card
            .background(.yellow)     // yellow behind it
    }
}

struct ViewBuilderPractice: View {
    var body: some View {
        VStack(spacing: 12) {
            // Card 1: one view

            YellowCard {
                Text("Milo")
            }

            // Card 2: two views
            YellowCard {
                HStack {
                    Text("Milo")
                    Text("goal")
                }
            }
        }
    }
}

#Preview {
    ViewBuilderPractice()
}

