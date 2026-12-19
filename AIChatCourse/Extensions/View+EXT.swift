//
//  View+EXT.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/18/26.
//

import SwiftUI

extension View {
    func callToActionButton() -> some View {
        self
        .foregroundStyle(Color.white)
        .font(.headline)
        .frame(maxWidth: .infinity)
        .frame(height: 50)
        .background(.accent)
        .cornerRadius(10)
    }
}
