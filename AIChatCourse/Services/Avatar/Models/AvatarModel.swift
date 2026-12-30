//
//  AvatarModel.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/22/26.
//

import Foundation

struct AvatarModel: Hashable {
    let avatarId: String
    let name: String?
    let chracterOption: CharacterOption?
    let characterAction: CharacterAction?
    let characterLocation: CharacterLocation?
    let profileImageName: String?
    let authorId: String?
    let dataCreated: Date?

    init(
        avatarId: String,
        name: String? = nil,
        chracterOption: CharacterOption? = nil,
        characterAction: CharacterAction? = nil,
        characterLocation: CharacterLocation? = nil,
        profileImageName: String? = nil,
        authorId: String? = nil,
        dataCreated: Date? = nil
    ) {
        self.avatarId = avatarId
        self.name = name
        self.chracterOption = chracterOption
        self.characterAction = characterAction
        self.characterLocation = characterLocation
        self.profileImageName = profileImageName
        self.authorId = authorId
        self.dataCreated = dataCreated
    }

    var characterDescription: String {
        AvatarDescriptionBuilder(avatar: self).characterDescription
    }

    static var mock: AvatarModel {
        mocks[0]
    }

    static var mocks: [AvatarModel] {
        [
            AvatarModel(
                avatarId: UUID().uuidString,
                name: "Alpha",
                chracterOption: .alien,
                characterAction: .smiling,
                characterLocation: .park,
                profileImageName: Constants.randomImage,
                authorId: UUID().uuidString,
                dataCreated: .now
            ),
            AvatarModel(
                avatarId: UUID().uuidString,
                name: "Beta",
                chracterOption: .dog,
                characterAction: .crying,
                characterLocation: .forest,
                profileImageName: Constants.randomImage,
                authorId: UUID().uuidString,
                dataCreated: .now
            ),
            AvatarModel(
                avatarId: UUID().uuidString,
                name: "Gamma",
                chracterOption: .cat,
                characterAction: .drinking,
                characterLocation: .forest,
                profileImageName: Constants.randomImage,
                authorId: UUID().uuidString,
                dataCreated: .now
            ),
            AvatarModel(
                avatarId: UUID().uuidString,
                name: "Delta",
                chracterOption: .woman,
                characterAction: .lookingAround,
                characterLocation: .city,
                profileImageName: Constants.randomImage,
                authorId: UUID().uuidString,
                dataCreated: .now
            )
        ]
    }

}

struct AvatarDescriptionBuilder {
    let chracterOption: CharacterOption
    let characterAction: CharacterAction
    let characterLocation: CharacterLocation

    init(chracterOption: CharacterOption, characterAction: CharacterAction, characterLocation: CharacterLocation) {
        self.chracterOption = chracterOption
        self.characterAction = characterAction
        self.characterLocation = characterLocation
    }

    init(avatar: AvatarModel) {
        self.chracterOption = avatar.chracterOption ?? .default
        self.characterAction = avatar.characterAction ?? .default
        self.characterLocation = avatar.characterLocation ?? .default
    }

    var characterDescription: String {
        let prefix = chracterOption.startWithVowel ? "An" : "A"
        return "\(prefix) \(chracterOption.rawValue) that is \(characterAction.rawValue) in the \(characterLocation.rawValue)."
    }
}


enum CharacterOption: String, CaseIterable, Hashable {
    case man, woman, alien, robot, dog, cat, elephant

    static var `default`: Self { .man }
    var startWithVowel: Bool {
        switch self {
        case .alien, .elephant:
            return true
        default:
            return false
        }
    }
}

enum CharacterAction: String {
    case smiling, sitting, drinking, sleeping, playing, crying, laughing, thinking, dancing, looking, lookingAround

    static var `default`: Self { .smiling }
}

enum CharacterLocation: String {
    case home, work, park, beach, city, forest, mountain, space

    static var `default`: Self { .city }
}
