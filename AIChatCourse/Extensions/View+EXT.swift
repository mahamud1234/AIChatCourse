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

    func tappableArea() -> some View {
        self
        .padding(8)
        .background(Color.black.opacity(0.0001))
    }

    func clearingListBackground() -> some View {
        self
        .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
        .listRowBackground(Color.clear)
    }

    func addLinearBackgroundToText() -> some View {
        self
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                LinearGradient(
                    colors: [
                        Color.black.opacity(0),
                        Color.black.opacity(0.3),
                        Color.black.opacity(0.4)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
    }
}
