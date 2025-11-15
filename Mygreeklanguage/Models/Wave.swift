//
//  Wave.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 19.05.2025.
//

import Foundation

struct Wave: Identifiable {
    let id = UUID()
    let amplitude: CGFloat
    let speed: Double
    let phaseOffset: Double
    let x: CGFloat
    let y: CGFloat
    let imageName: String
}
