//
//  OnboardingCompletedView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/18/26.
//

import SwiftUI

struct OnboardingCompletedView: View {
    @Environment(AppState.self) private var root
    var body: some View {
        NavigationStack {
            VStack {
                Text("On Boarding Completed")
                    .frame(maxHeight: .infinity)
                Button {
                    // finish onboarding and enter app
                    onFinishButtonPressed()
                } label: {
                    Text("Finished")
                        .callToActionButton()
                }
            }
            .padding(20)
        }
    }

    func onFinishButtonPressed() {
        // other logic to complete onboarding
        root.updateViewState(showTabBarView: true)
    }

}

#Preview {
    OnboardingCompletedView()
        .environment(AppState())
}
