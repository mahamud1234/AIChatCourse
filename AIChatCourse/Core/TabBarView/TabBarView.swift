//
//  TabBarView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/17/26.
//

import SwiftUI

struct TabBarView: View {
    var body: some View {
        TabView {
            Tab("Explore", systemImage: "house"){
                ExploreView()
            }
            Tab("Chats", systemImage: "bubble.left.and.bubble.right.fill"){
                ChatsView()
            }
            Tab("Profile", systemImage: "person.crop.circle"){
                ProfileView()
            }
        }
    }
}

#Preview {
    TabBarView()
}
