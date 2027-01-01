//
//  Color+EXT.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 1/1/27.
//


import SwiftUI

extension Color {

    init(hex: String) {
        let text = hex.replacingOccurrences(of: "#", with: "")
        let number = Int(text, radix: 16) ?? 0

        let red = Double((number >> 16) & 0xFF) / 255
        let green = Double((number >> 8) & 0xFF) / 255
        let blue = Double(number & 0xFF) / 255

        self.init(red: red, green: green, blue: blue)
    }
}
