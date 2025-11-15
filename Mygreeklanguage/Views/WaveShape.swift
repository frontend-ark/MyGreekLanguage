//
//  ContentView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 14.05.2025.
//

import SwiftUI
//
//struct WaveShape: Shape {
//    var yOffset: CGFloat
//
//    var animatableData: CGFloat {
//        get { yOffset }
//        set { yOffset = newValue }
//    }
//
//    func path(in rect: CGRect) -> Path {
//        var path = Path()
//        let waveHeight: CGFloat = 20
//        let wavelength: CGFloat = rect.width / 1.5
//
//        path.move(to: CGPoint(x: 0, y: rect.height / 2 + yOffset))
//
//        for x in stride(from: 0, to: rect.width, by: 1) {
//            let relativeX = x / wavelength
//            let sine = sin(relativeX * .pi * 2)
//            let y = waveHeight * sine + rect.height / 2 + yOffset
//            path.addLine(to: CGPoint(x: x, y: y))
//        }
//
//        path.addLine(to: CGPoint(x: rect.width, y: rect.height))
//        path.addLine(to: CGPoint(x: 0, y: rect.height))
//        path.closeSubpath()
//
//        return path
//    }
//}


struct WaveShape: Shape {
    var yOffset: CGFloat

    var animatableData: CGFloat {
        get { yOffset }
        set { yOffset = newValue }
    }

    func path(in rect: CGRect) -> Path {
        var path = Path()

        let waveHeight: CGFloat = 20
        let wavelength = rect.width / 1.2

        path.move(to: CGPoint(x: 0, y: rect.height))
        for x in stride(from: 0, to: rect.width, by: 1) {
            let relativeX = x / wavelength
            let sine = sin(relativeX * .pi * 2 + yOffset)
            let y = waveHeight * sine + 20
//            let y = rect.height - waveHeight + (sine * waveHeight)
            path.addLine(to: CGPoint(x: x, y: y))
        }

        path.addLine(to: CGPoint(x: rect.width, y: rect.height))
        path.addLine(to: CGPoint(x: 0, y: rect.height))
        path.closeSubpath()

        return path
    }
}
