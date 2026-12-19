
//  AppView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/13/26.
//

import SwiftUI

// tabbar view
// onboarding view



struct AppView: View {

    @State var appState: AppState = AppState()

    var body: some View {
        AppViewBuilder(
            showTabBar: appState.showTabBar,
            tabbarView: {
                TabBarView()
            },
            onboardingView: {
                WelcomeView()
            }
        )
        .environment(appState)
    }
}

#Preview("AppView - Tabbar") {
    AppView(appState: AppState(showTabBar: true))
}

#Preview("AppView - onboarding") {
    AppView(appState: AppState(showTabBar: false))
}
