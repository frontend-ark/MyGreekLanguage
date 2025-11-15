//
//  IconView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 16.07.2025.
//

import SwiftUI

struct IconView: View {
    let item: IconItem
    let action: (String) -> Void  // Вызывается при нажатии

    var body: some View {
        VStack(spacing: 4) {
            Image(item.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 120)
            VStack(spacing: 2) {
                Text(item.label)
                    .font(.custom("GentiumBookPlus-Bold", size: 16))
                    
                Text(item.description)
                    .font(.custom("UbuntuCondensed-Regular", size: 13))
                    
            }
            .offset(x: item.textOffsetX)
            .offset(y: item.textOffsetY)
            .foregroundColor(Color("SearchWordMenuGreekText"))
        }
        .frame(width: 140)
        .onTapGesture {
            action(item.letter)
        }
    }
}
