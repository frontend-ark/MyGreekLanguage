//
//  test.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 29.05.2025.
//


import SwiftUI
import AVFoundation

struct Test: View {
        var body: some View {
            Button("Говори!") {
                let utterance = AVSpeechUtterance(string: "Καλημέρα")
                utterance.voice = AVSpeechSynthesisVoice(language: "el-GR")
                utterance.rate = 0.5
                let synthesizer = AVSpeechSynthesizer()
                synthesizer.speak(utterance)
            }
            
            VStack(spacing: 4) {
                Image("IconHorses")
                    .resizable()
                    .frame(width: 403.32, height: 280)
            }
            
        }

    }


#Preview {
    Test()
}
