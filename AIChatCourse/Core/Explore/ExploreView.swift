//
//  ExploreView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/17/26.
//

import SwiftUI

struct ExploreView: View {

    @State private var featureAvatars: [AvatarModel] = AvatarModel.mocks
    @State private var categories: [CharacterOption] = CharacterOption.allCases
    var body: some View {
        NavigationStack {
            List {
                featuredSection
                categorySection
            }
            .navigationTitle("Explore")
        }
    }

    private var featuredSection: some View {
        Section {
            ZStack {
                CarouselView(items: featureAvatars) { avatar in
                    HeroCell(
                        title: avatar.name,
                        subtitle: avatar.characterDescription,
                        imageName: avatar.profileImageName
                    )
                }
            }
            .clearingListBackground()
        } header: {
            Text("Feature")
        }
    }

    private var categorySection: some View {
        Section {
            ZStack {
                ScrollView(.horizontal){
                    HStack(spacing: 12) {
                        ForEach(categories, id: \.self) { category in
                            CategoyCellView(
                                title: category.rawValue.capitalized,
                                imageName: Constants.randomImage,
                            )
                        }
                    }
                }
                .frame(height: 150)
                .scrollIndicators(.hidden)
                .scrollTargetLayout()
                .scrollTargetBehavior(.viewAligned)
            }
            .clearingListBackground()
        } header: {
            Text("Categories")
        }
    }
}

#Preview {
    ExploreView()
}
