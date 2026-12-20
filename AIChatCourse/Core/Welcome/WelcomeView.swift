//
//  WelcomeView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/18/26.
//

import SwiftUI

struct WelcomeView: View {
    @State var imageString: String = Constants.randomImage
    var body: some View {
        NavigationStack {
            VStack {
                ImageLoaderView(urlString: imageString)
                    .ignoresSafeArea()
                    .frame(maxHeight: .infinity)

                VStack(spacing: 16){

                    titleSection

                    ctaButtons

                    privacyPolicy
                }
                .padding(16)
            }
        }
    }

    private var titleSection: some View {
        VStack {
            Text("AI Chat 🤙")
                .font(.largeTitle)
                .bold()
            Text("YouTube @ Swiftfulthinking")
                .font(.subheadline)
        }
    }

    private var ctaButtons: some View {
        VStack {
            NavigationLink {
                OnboardingCompletedView()
            } label: {
                Text("Get Started")
                    .callToActionButton()
            }

            Text("Already have an account? Sign in.")
                .underline()
                .tappableArea()
                .onTapGesture {
                    //
                }
        }
    }

    private var privacyPolicy: some View {
        HStack(spacing: 8) {
            Link(destination: URL(string: Constants.termsOfServiceURL)!) {
                Text("Term of service")
            }
            Circle()
                .fill(.accent)
                .frame(width: 4, height: 4)
            Link(destination: URL(string: Constants.privacyPolicyURL)!) {
                Text("Privacy Policy")
            }
        }
        .foregroundStyle(.accent)
    }
}

#Preview {
    WelcomeView()
}
