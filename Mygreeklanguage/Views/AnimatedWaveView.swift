//
//  AnimatedWaveView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 19.05.2025.
//

import SwiftUI

struct AnimatedWaveView: View {
    let wave: Wave
    
    // ❗ Постоянные значения, заранее сгенерированные
    let width: CGFloat = CGFloat.random(in: 200...320)
    let opacity: Double = Double.random(in: 0.3...0.6)

    var body: some View {
            TimelineView(.animation) { timeline in
                let time = timeline.date.timeIntervalSinceReferenceDate
                let yOffset = sin(time * wave.speed + wave.phaseOffset) * wave.amplitude

                Image(wave.imageName)
                    .resizable()
                    .frame(width: width, height: 350)
                    .opacity(1.0)
//                    .background(Color.white.opacity(0.5))
//                    .border(Color.red)
                    .offset(y: yOffset)
                    .position(x: wave.x, y: wave.y)
            }
    }
}
