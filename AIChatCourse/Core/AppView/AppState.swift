//
//  AppState.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/19/26.
//
import SwiftUI

@Observable
class AppState {
    private(set) var showTabBar: Bool {
        didSet {
            UserDefaults.showTabBarView2 = showTabBar
        }
    }

    init(showTabBar: Bool = UserDefaults.showTabBarView2) {
        self.showTabBar = showTabBar
    }

    func updateViewState(showTabBarView: Bool) {
        showTabBar = showTabBarView
    }
}

extension UserDefaults {
    private struct Keys {
        static let showTabBarView2 = "showTabBarView3"
    }
    static var showTabBarView2: Bool {
        get {
            standard.bool(forKey: Keys.showTabBarView2)
        }
        set {
            standard.set(newValue, forKey: Keys.showTabBarView2)
        }
    }
}
