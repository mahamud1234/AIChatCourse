//
//  ChatRowCellView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/30/26.
//

import SwiftUI

struct ChatRowCellView: View {
    var imageName: String? = Constants.randomImage
    var headline: String? = "Alpha"
    var subheadline: String? = "this is what i was talking about"
    var hasNewChat: Bool = true

    var body: some View {
        HStack(spacing: 8) {
            ZStack {
                if let imageName {
                    ImageLoaderView(urlString: imageName)
                } else {
                    Rectangle()
                        .fill(Color.gray.opacity(0.5))
                }
            }
            .frame(width: 50, height: 50)
            .clipShape(Circle())
            VStack(alignment: .leading, spacing: 4) {
                if let headline {
                    Text(headline)
                        .font(.headline)
                }
                if let subheadline {
                    Text(subheadline)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if hasNewChat {
                Text("New")
                    .font(.caption)
                    .bold()
                    .foregroundColor(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 6)
                    .background(Color.blue)
                    .cornerRadius(6)
            }
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 12)
        .background (Color(uiColor: UIColor.systemBackground))
    }
}

#Preview {
    ZStack {
        Color.gray.ignoresSafeArea()
        List {
            ChatRowCellView()
                .clearingListBackground()
            ChatRowCellView(headline: nil)
                .clearingListBackground()
            ChatRowCellView(subheadline: nil)
                .clearingListBackground()
            ChatRowCellView(imageName: nil)
                .clearingListBackground()
            ChatRowCellView(hasNewChat: false)
                .clearingListBackground()
        }
            
    }
}
