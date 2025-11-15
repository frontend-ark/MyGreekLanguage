//
//  MicPngButton.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 01.10.2025.
//
import SwiftUI

struct MicPngButton: View {
    let size: CGFloat
    let imageName: String
    let isOn: Bool
    let tap: () -> Void
    
    var body: some View {
        Button(action: tap) {
            Image(imageName) // ← твой PNG из Assets
                .resizable()
                .renderingMode(.original) // не перекрашивать
                .frame(width: size, height: size)
                .scaleEffect(isOn ? 0.95 : 1) // лёгкий фидбек при нажатии
                .animation(.spring(response: 0.25), value: isOn)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(isOn ? "Остановить запись" : "Начать запись")
    }
}
