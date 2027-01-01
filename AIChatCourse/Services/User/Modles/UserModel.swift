//
//  UserModel.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 1/1/27.
//

import SwiftUI

struct UserModel {
    let userId: String
    let dateCreated: Date?
    let didCompleteOnboarding: Bool?
    let profileColorHex: String?

    init(
        userId: String,
        dateCreated: Date?,
        didCompleteOnboarding: Bool?,
        profileColorHex: String?
    ) {
        self.userId = userId
        self.dateCreated = dateCreated
        self.didCompleteOnboarding = didCompleteOnboarding
        self.profileColorHex = profileColorHex
    }

    var profileColor: Color {
        guard let profileColorHex else { return .accentColor }
        return Color(hex: profileColorHex)
    }


    static var mock: Self {
        mocks[0]
    }

    static var mocks: [Self] {
        let now = Date()

        return [
            UserModel(
                userId: "user_1",
                dateCreated: now,
                didCompleteOnboarding: true,
                profileColorHex: "#33A1FF"
            ),
            UserModel(
                userId: "user_2",
                dateCreated: now.addingTimeInterval(days: -1),
                didCompleteOnboarding: false,
                profileColorHex: "#FF5733"
            ),
            UserModel(
                userId: "user_3",
                dateCreated: now.addingTimeInterval(days: -3, hours: -2),
                didCompleteOnboarding: true,
                profileColorHex: "#7DFF33"
            ),
            UserModel(
                userId: "user_4",
                dateCreated: nil,
                didCompleteOnboarding: nil,
                profileColorHex: nil
            )
        ]
    }

}
