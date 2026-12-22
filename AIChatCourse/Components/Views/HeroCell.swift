//
//  HeroCell.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/22/26.
//

import SwiftUI

struct HeroCell: View {
    var title: String? = "Hero"
    var subtitle: String? = "A alien that is smiling in the park"
    var imageName: String? = Constants.randomImage

    var body: some View {
        ZStack {
            if let imageName {
                ImageLoaderView(urlString: imageName)
            } else {
                Rectangle()
                    .fill(Color.accent)
            }
        }
        .overlay(
            alignment: .bottomLeading,
            content: {
                VStack(alignment: .leading, spacing: 4) {
                if let title {
                        Text(title)
                            .font(.headline)
                    }
                if let subtitle {
                        Text(subtitle)
                            .font(.subheadline)
                    }
                }
                .padding(16)
                .foregroundStyle(Color.white)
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
        )
        .cornerRadius(16)
    }
}

#Preview {
    ScrollView {
        VStack(spacing: 10) {
            HeroCell(title: nil)
                .frame(width: 300, height: 200)
            HeroCell(subtitle: nil)
                .frame(width: 300, height: 200)
            HeroCell(imageName: nil)
                .frame(width: 300, height: 200)
            HeroCell()
                .frame(width: 180, height: 120)
            HeroCell()
                .frame(width: 350, height: 300)
        }
        .padding()
    }
}
