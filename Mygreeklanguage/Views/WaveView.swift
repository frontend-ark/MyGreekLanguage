//
//  WaveView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 21.05.2025.
//
import SwiftUI
//
//struct WaveView: View {
//    let layers: [WaveLayer]
//    @State private var waveOffset: CGFloat = 0
//
//    var body: some View {
//        GeometryReader { geometry in
//            ZStack(alignment: .bottom) {
//                ForEach(layers) { layer in
//                    WaveShape(yOffset: waveOffset)
//                        .fill(layer.color)
//                        .opacity(layer.opacity)
//                        .frame(height: geometry.size.height) // фикс на растягивание волны
//                        .offset(y: -layer.offsetY) // ВАЖНО: поднимаем вверх от нижней границы
//                        .animation(
//                            .linear(duration: layer.duration)
//                                .repeatForever(autoreverses: false),
//                            value: waveOffset
//                        )
//                }
//            }
//            .onAppear {
//                withAnimation(.linear(duration: 2).repeatForever(autoreverses: false)) {
//                        waveOffset = .pi * 2
//                    }
//            }
//        }
//    }
//}

struct WaveView: View {
    let layers: [WaveLayer]

    var body: some View {
        TimelineView(.animation) { timeline in
            let time = timeline.date.timeIntervalSinceReferenceDate
            ZStack(alignment: .bottom) {
                ForEach(layers) { layer in
                    let phase = CGFloat(time.remainder(dividingBy: layer.duration) / layer.duration) * .pi * 2
                    WaveShape(yOffset: phase)
                        .fill(layer.color)
                        .opacity(layer.opacity)
                        .offset(y: -layer.offsetY)
                }
            }
        }
    }
}


//struct WaveView: View {
//    let layers: [WaveLayer]
//
//    var body: some View {
//        TimelineView(.animation) { timeline in
//            let time = timeline.date.timeIntervalSinceReferenceDate
//            ZStack(alignment: .bottom) {
//                ForEach(layers.indices, id: \.self) { i in
//                    let layer = layers[i]
//                    // направление влево/вправо чередуется
//                    let sign: CGFloat = i % 2 == 0 ? 1 : -1
//                    let phase = CGFloat(time.remainder(dividingBy: layer.duration) / layer.duration) * .pi * 2 * sign
//
//                    WaveShape(yOffset: phase)
//                        .fill(layer.color)
//                        .opacity(layer.opacity)
//                        .offset(y: -layer.offsetY)
//                }
//            }
//        }
//    }
//}


//struct WaveView: View {
//    let layers: [WaveLayer]
//
//    var body: some View {
//        TimelineView(.animation) { timeline in
//            let time = timeline.date.timeIntervalSinceReferenceDate
//
//            Canvas { context, size in
//                for layer in layers {
//                    let phase = CGFloat(time.remainder(dividingBy: layer.duration) / layer.duration) * .pi * 2
//                    var path = Path()
//
//                    let waveHeight: CGFloat = 20
//                    let wavelength = size.width / 1.2
//
//                    path.move(to: CGPoint(x: 0, y: size.height))
//                    for x in stride(from: 0, to: size.width, by: 1) {
//                        let relativeX = x / wavelength
//                        let sine = sin(relativeX * .pi * 2 + phase)
//                        let y = waveHeight * sine + 20
//                        path.addLine(to: CGPoint(x: x, y: y))
//                    }
//
//                    path.addLine(to: CGPoint(x: size.width, y: size.height))
//                    path.closeSubpath()
//
//                    context.fill(path, with: .color(layer.color.opacity(layer.opacity)))
//                }
//            }
//            .frame(height: 180)
//        }
//    }
//}
