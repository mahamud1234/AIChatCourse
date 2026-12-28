//
//  CategoyCellView.swift
//  AIChatCourse
//
//  Created by Md Mahamudul Islam on 12/27/26.
//

import SwiftUI

struct CategoyCellView: View {
    var title: String = "Aliens"
    var imageName: String = Constants.randomImage
    var fontSize: Font = .title2
    var cornerRadius: CGFloat = 16

    var body: some View {
        ImageLoaderView(urlString: imageName)
            .aspectRatio(1, contentMode: .fit)
            .overlay(alignment: .bottomLeading){
                Text(title)
                    .font(fontSize)
                    .fontWeight(.medium)
                    .padding(16)
                    .foregroundColor(.white)
                    .addLinearBackgroundToText()
            }
            .cornerRadius(cornerRadius)
    }
}

#Preview {
    CategoyCellView()
        .frame(width: 150)
}
