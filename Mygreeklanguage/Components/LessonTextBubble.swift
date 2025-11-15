//
//  LessonBubble.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 27.09.2025.
//

import SwiftUI
import AVFoundation

struct LessonBubble: View {
    let text: String
    let language: String?
    let showSpeaker: Bool
    
    // стиль
    var style: BubbleStyle = .neutral

    
    // Для озвучки
    private let synthesizer = AVSpeechSynthesizer()
    
    var body: some View {
        HStack(alignment: .center) {
            Text(text)
                .font(.custom(style.fontName, size: style.fontSize))
                .foregroundColor(style.fontColor)
                .lineSpacing(style.lineSpacing)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true) // 🔑 текст расширяется
//                .padding(EdgeInsets(top: 20, leading: 15, bottom: 30, trailing: 12))
                .padding(.vertical, 12)
                        .padding(.leading, 12)
                        .padding(.trailing, showSpeaker ? 12 : style.extraTrailingPadding) 
            
                
            Spacer(minLength: 8)

            
            if showSpeaker, let language {
                Button {
                    speak(text: text, language: language)
                } label: {
                    Image(systemName: "speaker.wave.2.fill")
                        .font(.title3)
                        .foregroundColor(style.fontColor)
                }
                .buttonStyle(.plain)
                .contentShape(Rectangle())
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 15)
            .fill(Color("Color_FCFCFC"))
            .shadow(color: Color("Color_8A7142").opacity(0.4), radius: 4, x: 0, y: 4)
        )
        .frame(maxWidth: 300, alignment: .leading)
        .padding(.horizontal)
        
    }
        
        
    
    // Функция для воспроизведения речи
    private func speak(text: String, language: String) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: language)
        utterance.rate = 0.5
        synthesizer.speak(utterance)
    }
}


#Preview {
    VStack(spacing: 20) {
        // Пример без озвучки
        LessonBubble(
            text: """
                        Буква «άλφα» в греческом языке читается
                        так же как и русская 
                        «а» в слове «мама».
                        
                        Вот пример длинного текста, 
                        который переносится
                        и занимает несколько строк.
                        """,
            language: nil,
            showSpeaker: false,
            style: .russian
        )
        
        // Пример с озвучкой (греческий)
        LessonBubble(
            text: "Καλημέρα",
            language: "el-GR",
            showSpeaker: true,
            style: .greek
        )
    }
    .padding()
    .background(Color("MenuIslandColor")) // для наглядности
}
