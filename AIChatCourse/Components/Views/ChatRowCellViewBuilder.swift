//
//  ChatRowCellViewBuilder.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/31/26.
//

import SwiftUI

struct ChatRowCellViewBuilder: View {
    var currentuserId: String? = ""
    var chat: ChatModel = .mock

    var getAvatar: () async -> AvatarModel?
    @State private var avatar: AvatarModel? = nil

    var getLastChatMassage: () async -> ChatMassageModel?
    @State private var lastChatMassage: ChatMassageModel? = nil

    @State private var didLoadAvatar: Bool = false
    @State private var didLoadChatMassage: Bool = false

    private var isLoading: Bool {
        if didLoadAvatar && didLoadChatMassage {
            return false
        }
        return true
    }

    private var hasNewChat: Bool {
        guard let currentuserId, let lastChatMassage else { return false }
        return lastChatMassage.hasBeenSeenBy(userId: currentuserId)
    }

    private var subheadline: String? {
        if isLoading {
            return "Loading..."
        }
        if avatar == nil {
            return "Error..."
        }

        return lastChatMassage?.content
    }

    var body: some View {
        ChatRowCellView(
            imageName: avatar?.profileImageName,
            headline: isLoading ? "Loading..." : avatar?.name,
            subheadline: subheadline,
            hasNewChat: hasNewChat
        )
        .task {
            avatar = await getAvatar()
            didLoadAvatar = true
        }
        .task {
            lastChatMassage = await getLastChatMassage()
            didLoadChatMassage = true
        }
    }
}

#Preview {
    ChatRowCellViewBuilder(chat: .mock, getAvatar: {
        try? await Task.sleep(for: .seconds(4))
        return .mock
    }, getLastChatMassage: {
        try? await Task.sleep(for: .seconds(4))
        return .mock
    })

    ChatRowCellViewBuilder(chat: .mock, getAvatar: {
        return .mock
    }, getLastChatMassage: {
        return .mock
    })

    ChatRowCellViewBuilder(chat: .mock, getAvatar: {
        nil
    }, getLastChatMassage: {
        nil
    })
}
