//
//  WelcomeView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/18/26.
//

import SwiftUI

struct WelcomeView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Text("Welcome")
                    .frame(maxHeight: .infinity)
                NavigationLink {
                    OnboardingCompletedView()
                } label: {
                    Text("Get Started")
                        .callToActionButton()
                }
            }
            .padding(20)
        }
    }
}

#Preview {
    WelcomeView()
}
