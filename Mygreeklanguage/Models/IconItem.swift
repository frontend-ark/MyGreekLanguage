//
//  IconItem.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 16.07.2025.
//

import SwiftUI

struct IconItem: Identifiable {
    let id = UUID()
    let imageName: String       // имя изображения
    let label: String           // "Α α - άλογα"
    let description: String     // "Άλογα - Лошади"
    let x: CGFloat              // доля по ширине (0.0–1.0)
    let y: CGFloat              // доля по высоте (0.0–1.0)
    let letter: String          // буква, связанная с иконкой
    let scale: CGFloat
    let textOffsetX: CGFloat
    let textOffsetY: CGFloat
}
