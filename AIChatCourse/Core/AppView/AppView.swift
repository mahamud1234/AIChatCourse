
//  AppView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/13/26.
//

import SwiftUI

// tabbar view
// onboarding view


struct AppView: View {
    @AppStorage("showTabBarView") var showTabBar: Bool = false
    var body: some View {
        AppViewBuilder(
            showTabBar: showTabBar,
            tabbarView: {
                ZStack {
                    Color.green.ignoresSafeArea()
                    Text("tabbar")
                }
            },
            onboardingView: {
                ZStack {
                    Color.red.ignoresSafeArea()
                    Text("onboarding")
                }
            }
        )
    }
}

#Preview("AppView - Tabbar") {
    AppView(showTabBar: true)
}

#Preview("AppView - onboarding") {
    AppView(showTabBar: false)
}
