//
//  OnboardingIntroView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/20/26.
//

import SwiftUI

struct OnboardingIntroView: View {
    var body: some View {
        VStack {
            Text("Make your own \(avatarsText) and chat with them!\n\nHave \(conversationsText) with AI generated resposes.")
                .frame(maxHeight: .infinity)
                .baselineOffset(6)
                .padding(24)

            NavigationLink {
                OnboardingColorView()
            } label: {
                Text("Get Started")
                    .callToActionButton()
            }
        }
        .font(.title3)
        .padding(24)
        .toolbarVisibility(.hidden, for: .navigationBar)
    }

    private var avatarsText: Text {
        Text("avatars")
            .foregroundStyle(Color.accent)
            .fontWeight(.semibold)
    }
    private var conversationsText: Text {
        Text("real conversations")
            .foregroundStyle(Color.accent)
            .fontWeight(.semibold)
    }
}

#Preview {
    OnboardingIntroView()
}
