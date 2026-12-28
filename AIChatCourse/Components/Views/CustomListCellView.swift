//
//  CustomListCellView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/28/26.
//

import SwiftUI

struct CustomListCellView: View {
    var title: String? = "alpha"
    var subtitle: String? = "a alien that is smiling in the park"
    var listImage: String? = Constants.randomImage
    var body: some View {
        HStack(spacing: 8) {
            ZStack {
                if let listImage {
                    ImageLoaderView(urlString: listImage)
                } else {
                    Rectangle()
                        .fill(Color.gray.opacity(0.4))
                }
            }
            .aspectRatio(1, contentMode: .fit)
            .frame(height: 60)
            .cornerRadius(16)

            VStack(alignment: .leading, spacing: 4) {
                if let title {
                    Text(title.capitalized)
                        .font(.headline)
                }
                if let subtitle {
                    Text(subtitle)
                        .font(.subheadline)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(12)
        .padding(.vertical, 4)
        .background(Color(uiColor: .systemBackground))
    }
}


#Preview {
    ZStack {
        Color.gray.ignoresSafeArea()
        VStack {
            CustomListCellView()
            CustomListCellView(subtitle: nil)
            CustomListCellView(listImage: nil)
            CustomListCellView(title: nil)
        }
    }
}
