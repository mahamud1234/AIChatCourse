//
//  ChatMassageModel.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/29/26.
//

import Foundation

struct ChatMassageModel {
    let id: String
    let chatId: String
    let authorId: String?
    let content: String?
    let seenByIds: [String]?
    let dateCreated: Date?

    init(
        id: String,
        chatId: String,
        authorId: String? = nil,
        content: String? = nil,
        seenByIds: [String]? = nil,
        dateCreated: Date? = nil
    ) {
        self.id = id
        self.chatId = chatId
        self.authorId = authorId
        self.content = content
        self.seenByIds = seenByIds
        self.dateCreated = dateCreated
    }

    func hasBeenSeenBy(userId: String) -> Bool {
        guard let seenByIds else { return false }
        return seenByIds.contains(userId)
    }

    static var mock: ChatMassageModel {
        mocks[0]
    }

    static var mocks: [ChatMassageModel] {
        let now = Date()

        return [
            ChatMassageModel(
                id: "msg_1",
                chatId: "mock_chat_1",
                authorId: "user_1",
                content: "Hello, how are you?",
                seenByIds: ["user_1", "user_2"],
                dateCreated: now.addingTimeInterval(minutes: -10)
            ),
            ChatMassageModel(
                id: "msg_2",
                chatId: "mock_chat_1",
                authorId: "avatar_1",
                content: "I'm doing great! How can I help you today?",
                seenByIds: ["user_1", "user_2, user_3"],
                dateCreated: now.addingTimeInterval(minutes: -8)
            ),
            ChatMassageModel(
                id: "msg_3",
                chatId: "mock_chat_1",
                authorId: "user_1",
                content: "Can you tell me a fun fact about space?",
                seenByIds: ["user_1"],
                dateCreated: now.addingTimeInterval(minutes: -5)
            ),
            ChatMassageModel(
                id: "msg_4",
                chatId: "mock_chat_1",
                authorId: "avatar_1",
                content: "Sure! One day on Venus is longer than one year on Venus.",
                seenByIds: nil,
                dateCreated: now.addingTimeInterval(minutes: -1)
            )
        ]
    }
}
