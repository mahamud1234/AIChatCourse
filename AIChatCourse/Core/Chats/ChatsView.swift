//
//  ChatsView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/17/26.
//

import SwiftUI

struct ChatsView: View {
    @State private var chats: [ChatModel] = ChatModel.mocks
    var body: some View {
        NavigationStack {
            List {
                ForEach(chats) { chat in
                    ChatRowCellViewBuilder(
                        currentuserId: nil,
                        chat: chat,
                        getAvatar: {
                            try? await Task.sleep(for: .seconds(1))
                            return .mock
                        },
                        getLastChatMassage: {
                            try? await Task.sleep(for: .seconds(1))
                            return .mock
                        }
                    )
                    .clearingListBackground()
                }
            }
                .navigationTitle("Chats")
        }
    }
}

#Preview {
    ChatsView()
}
