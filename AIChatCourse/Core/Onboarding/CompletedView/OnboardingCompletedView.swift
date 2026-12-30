//
//  OnboardingCompletedView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/18/26.
//

import SwiftUI

struct OnboardingCompletedView: View {
    @Environment(AppState.self) private var root
    var selectedColor: Color = .green
    @State private var isCompletingProfileSetup: Bool = false

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 12) {
                Text("Setup Complete!")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .foregroundStyle(selectedColor)
                Text("We've set up your profile and you're ready to start chatting.")
                    .font(.title)
                    .fontWeight(.medium)
                    .foregroundStyle(.secondary)
            }
            .frame(maxHeight: .infinity)
            .safeAreaInset(
                edge: .bottom,
                alignment: .center,
                spacing: 16,
                content: {
                    ctaButton
                }
            )
            .padding(24)
            .toolbarVisibility(.hidden, for: .navigationBar)
        }
    }

    private var ctaButton: some View {
        Button {
            // finish onboarding and enter app
            onFinishButtonPressed()
        } label: {
            ZStack {
                if isCompletingProfileSetup {
                    ProgressView()
                        .tint(.white)
                } else {
                    Text("Finish")
                }
            }
            .callToActionButton()
        }
        .disabled(isCompletingProfileSetup)
    }


    func onFinishButtonPressed() {
        isCompletingProfileSetup = true

        Task {
            try? await Task.sleep(for: .seconds(2))
            isCompletingProfileSetup = false

            // other logic to complete onboarding
            root.updateViewState(showTabBarView: true)
        }
    }

}

#Preview {
    OnboardingCompletedView(selectedColor: .blue)
        .environment(AppState())
}
