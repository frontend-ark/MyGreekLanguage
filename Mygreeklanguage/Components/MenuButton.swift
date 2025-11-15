//
//  MenuButton.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 28.05.2025.
//

//import SwiftUI
//
//struct MenuButton: View {
//    let icon: String
//    let label: String
//    let offset: CGPoint
//    var iconSize: CGSize = CGSize(width: 36, height: 36)
//    var iconOffset: CGSize = .zero
//
//    var body: some View {
//        VStack(spacing: 4) {
//            ZStack {
//                Circle()
//                    .fill(Color("MenuButtonFill"))
//                    .frame(width: 65, height: 65)
//                    .shadow(color: Color("MenuButtonShadeFill"), radius: 1, x: 0, y: 4)
//                    .overlay(
//                        Circle()
//                            .stroke(Color("MenuButtonStroke"), lineWidth: 2)
//                    )
//
//                Image(icon)
//                    .resizable()
//                    .interpolation(.high)
//                    .frame(width: iconSize.width, height: iconSize.height)
//                    .offset(iconOffset)
//            }
//
//            Text(label)
//                .font(.custom("UbuntuCondensed-Regular", size: 16))
//                .foregroundColor(Color("MenuTextBlue"))
//        }
//        .offset(x: offset.x, y: offset.y)
//    }
//}

import SwiftUI

struct MenuButton: View {
    let icon: String
    let label: String
    let offset: CGPoint
    var iconSize: CGSize = CGSize(width: 36, height: 36)
    var iconOffset: CGSize = .zero
    var action: () -> Void

    var body: some View {
        VStack(spacing: 4) {
            Button(action: action) {
                ZStack {
                    Circle()
                        .fill(Color("MenuButtonFill"))
                        .frame(width: 65, height: 65)
                        .shadow(color: Color("MenuButtonShadeFill"), radius: 1, x: 0, y: 4)
                        .overlay(
                            Circle()
                                .stroke(Color("MenuButtonStroke"), lineWidth: 2)
                        )

                    Image(icon)
                        .resizable()
                        .interpolation(.high)
                        .frame(width: iconSize.width, height: iconSize.height)
                        .offset(iconOffset)
                }
            }
            .buttonStyle(PlainButtonStyle()) // чтобы убрать system-анимацию и оставить свою

            Text(label)
                .font(.custom("UbuntuCondensed-Regular", size: 16))
                .foregroundColor(Color("MenuTextBlue"))
        }
        .offset(x: offset.x, y: offset.y)
    }
}
