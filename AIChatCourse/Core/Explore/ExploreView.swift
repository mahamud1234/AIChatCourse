//
//  ExploreView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/17/26.
//

import SwiftUI

struct ExploreView: View {
    let avatar = AvatarModel.mock
    var body: some View {
        NavigationStack {
            HeroCell(
                title: avatar.name,
                subtitle: avatar.characterDescription,
                imageName: avatar.profileImageName
            )
            .frame(height: 300)
            .navigationTitle("Explore")
        }
    }
}

#Preview {
    ExploreView()
}
