//
//  OnboardingColorView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/20/26.
//

import SwiftUI

struct OnboardingColorView: View {
    @State private var selectedColor: Color? = nil
    let profileColorArray: [Color] = [
            .red, .green, .orange,
            .blue, .mint, .purple,
            .cyan, .teal, .indigo, .yellow
        ]
    var body: some View {
        ScrollView {
            colorCircles
            .padding(.horizontal, 24)
        }
        .safeAreaInset(
            edge: .bottom,
            alignment: .center,
            spacing: 16,
            content: {
                ZStack {
                    if let selectedColor {
                        ctaButton(selectedColor: selectedColor)
                        .padding(24)
                        .background(Color(uiColor: .systemBackground))
                        .transition(AnyTransition.move(edge: .bottom))
                    }
                }
            }
        )
        .animation(.bouncy, value: selectedColor)
        .toolbarVisibility(.hidden, for: .navigationBar)
    }

    ////// ....................// ...........

    private func ctaButton (selectedColor: Color) -> some View {
        NavigationLink {
            OnboardingCompletedView(selectedColor: selectedColor)
        } label: {
            Text("Get Started")
                .callToActionButton()
        }
    }

    private var colorCircles: some View {
        LazyVGrid(
            columns: Array(
                repeating: GridItem(.flexible(), spacing: 16),
                count: 3
            ),
            alignment: .center,
            spacing: 16,
            pinnedViews: [.sectionHeaders],
            content: {
                Section(content: {
                    ForEach(profileColorArray, id: \.self){ color in
                        Circle()
                            .fill(.accent)
                            .overlay (
                                color
                                    .clipShape(Circle())
                                    .padding(selectedColor == color ? 6 : 0)
                            )
                            .onTapGesture {
                                selectedColor = color
                            }
                    }
                }, header: {
                    Text("select your profile color")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                })
            }
        )
    }
}

#Preview {
    NavigationStack {
        OnboardingColorView()
    }
    .environment(AppState())
}
