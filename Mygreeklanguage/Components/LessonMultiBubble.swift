//
//  LessonMultiBubble.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 01.10.2025.
//

import SwiftUI
import AVFoundation

struct BubbleLine {
    let text: String
    let style: BubbleStyle
    let speakLanguage: String? // например "el-GR" или nil
}

struct LessonMultiBubble: View {
    let lines: [BubbleLine]
    let showRecordButton: Bool
    
    private let synthesizer = AVSpeechSynthesizer()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(Array(lines.enumerated()), id: \.offset) { _, line in
                HStack(alignment: .center, spacing: 8) {
                    Text(line.text)
                        .font(.custom(line.style.fontName, size: line.style.fontSize))
                        .foregroundColor(line.style.fontColor)
                        .lineSpacing(line.style.lineSpacing)
                        .multilineTextAlignment(.leading)
                    
                    if let lang = line.speakLanguage {
                        Button {
                            speak(text: line.text, language: lang)
                        } label: {
                            Image(systemName: "speaker.wave.2.fill")
                                .foregroundColor(line.style.fontColor)
                        }
                    }
                }
            }
            
            if showRecordButton {
                Button(action: {
                    // TODO: подключить механику записи/оценки
                    print("🎤 Начать запись")
                }) {
                    Image("microphoneButton")
                        .resizable()
                        .scaledToFit()
                        .font(.headline)
                        .frame(width: 65, height: 65)
                    
//                        .foregroundColor(.white)
//                        .padding()
                        
//                        .background(Color("Grass"))
//                        .cornerRadius(10)
                }
                .buttonStyle(.plain)
                .padding(.top, 8)
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color("Color_FCFCFC"))
                .shadow(color: Color("Color_8A7142").opacity(0.3), radius: 4, x: 0, y: 3)
        )
        .padding(.horizontal)
    }
    
    private func speak(text: String, language: String) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: language)
        utterance.rate = 0.5
        synthesizer.speak(utterance)
    }
}


#Preview("LessonMultiBubble – samples") {
    // Пример 1: длинный русский текст + греческое слово с озвучкой + транскрипция
    let lines1: [BubbleLine] = [
        BubbleLine(
            text: "Буква «άλφα» в греческом языке читается так же, как и русская «а» в слове «мама».",
            style: .russian,
            speakLanguage: nil
        ),
        BubbleLine(
            text: "Μαμά",
            style: .greek,
            speakLanguage: "el-GR"   // 🔊 озвучка для этой строки
        ),
        BubbleLine(
            text: "/ma.ma/",
            style: .russian,
            speakLanguage: nil
        )
    ]

    // Пример 2: только греческие фразы, у второй есть озвучка
    let lines2: [BubbleLine] = [
        BubbleLine(text: "Γεια σας!", style: .greek, speakLanguage: nil),
        BubbleLine(text: "Ας μελετήσουμε το γράμμα άλφα.", style: .greek, speakLanguage: "el-GR")
    ]

    ScrollView {
        VStack(spacing: 20) {
            LessonMultiBubble(lines: lines1, showRecordButton: true)

            LessonMultiBubble(lines: lines2, showRecordButton: false)
        }
        .padding(.vertical, 24)
        .background(Color("MenuIslandColor")) // чтобы видеть границы пузыря на превью
    }
}
