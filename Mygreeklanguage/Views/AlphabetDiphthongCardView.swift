//
//  AlphabetSecondCardView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 26.09.2025.
//

import SwiftUI
import AVFoundation
//

struct AlphabetDiphthongCardView: View {
    @EnvironmentObject var router: Router
    @State private var lessons: [Lesson] = loadLessons()
    @StateObject private var vm = SpeechRecorderViewModel()
    @State private var tts = AVSpeechSynthesizer()
    
    let letter: String
    let readsAsText: String
    let greekText: String
    let russianText: String
    let greekLetterSound: String
    let translation: String
    
    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            
            
            ZStack()  {
                // 🌊 Фон
                Color("MenuIslandColor").ignoresSafeArea()
                
                VStack(spacing: 0) {
                    Text(russianText)
                        .font(.custom("UbuntuCondensed-Regular", size: 20))
                        .foregroundColor(Color("SearchWordMenuGreekText"))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.primary)
                        .padding(.horizontal, 30)
                        .padding(.top, 10)
                    
                    HStack(spacing: 20) {
                        Text(letter)
                            .font(.custom("GentiumBookPlus", size: width * 0.090))
                            .fontWeight(.semibold)
                            .foregroundColor(Color("SearchWordMenuGreekText"))

                        Text("читается как")
                            .font(.custom("UbuntuCondensed-Regular", size: 22))
                            .foregroundColor(Color("SearchWordMenuGreekText"))

                        Text(readsAsText)
                            .font(.custom("GentiumBookPlus", size: width * 0.090))
                            .fontWeight(.semibold)
                            .foregroundColor(Color("SearchWordMenuGreekText"))
                    }
                    .padding(.horizontal)
                    
                    // Линия над карточкой
                    Divider()
                        .overlay(Color.primary.opacity(0.15))
                        .padding(.horizontal, 28)
                        .padding(.top, 20)
                    
                    // Карточка со словом и переводом
                    HStack() {
                        VStack(alignment: .leading, spacing: 2) {
                            // Слово
                            Text(greekText)
                                .font(.custom("GentiumBookPlus", size: width * 0.080))
                                .fontWeight(.semibold)
                                .foregroundColor(Color("SearchWordMenuGreekText"))
                                .lineLimit(1)
                                .minimumScaleFactor(0.6)
                            
                            // Перевод
                            Text(translation)
                                .font(.custom("UbuntuCondensed-Regular", size: 20))
                                .foregroundColor(Color("SearchWordEnter"))
                        }
                        .padding(.leading, 48)
                        .padding(.top, 28)
                        .padding(.bottom, 40)
                        
                        Spacer()
                        
                        Button(action: { speakLetter() }) {
                            Image(systemName: "speaker.wave.2.fill")
                                .font(.system(size: width * 0.065, weight: .semibold))
                                .foregroundColor(Color("SearchWordMenuGreekText"))
                                .padding(.vertical)
                                .padding(.trailing, 48)
                                .frame(height: width * 0.10) // выравнивает по высоте текста
                                .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                    }
                    
                    // Разделитель под карточкой
                    Divider()
                        .overlay(Color.primary.opacity(0.15))
                        .padding(.horizontal, 28)
                    
                    
                    // МИКРОФОН PNG (пишет/останавливает)
                    MicPngButton(
                        size: 88,
                        imageName: "IconMicrophone",
                        isOn: vm.isRecording,
                        tap: { vm.toggle() }
                    )
                    .padding(.top, 35)
                    
                    // Результат распознавания и фидбек
                    Group {
                        switch vm.feedback {
                        case .success:
                            Text("✅ Отлично! Совпало.")
                                .font(.custom("UbuntuCondensed-Regular", size: 18))
                                .foregroundColor(.green)
                                .padding(.top, 4)
                            
                        case .failure:
                            Text("❌ Попробуй ещё раз")
                                .font(.custom("UbuntuCondensed-Regular", size: 18))
                                .foregroundColor(.red)
                                .padding(.top, 4)
                                .transition(.opacity)
                            
                        case .recording:
                            EmptyView() // ничего не показываем во время записи
                            
                        case .idle:
                            if !vm.recognizedText.isEmpty {
                                Text("Вы сказали: \(vm.recognizedText)")
                                    .font(.custom("UbuntuCondensed-Regular", size: 18))
                                    .foregroundColor(Color("SearchWordMenuGreekText"))
                                    .padding(.top, 8)
                                    .transition(.opacity)
                            }
                        }
                    }
                    .animation(.easeInOut(duration: 0.2), value: vm.feedback)
                }
            }
        }
        // передаём эталон в VM
        .onAppear { vm.setExpected(greekText) }
        // на всякий случай
        .onDisappear { if vm.isRecording { vm.stop() } }
    }

    // MARK: - Озвучка слова
    private func speakLetter() {
        // если запись шла — останавливаем
        if vm.isRecording { vm.stop() }

        // настраиваем сессию под воспроизведение
        let session = AVAudioSession.sharedInstance()
        do {
            try session.setCategory(.playback, mode: .default, options: [.duckOthers])
            try session.setActive(true, options: .notifyOthersOnDeactivation)
        } catch {
            print("⚠️ AVAudioSession playback error: \(error)")
        }

        // выбираем доступный голос (греческий → дефолт)
        let voice = AVSpeechSynthesisVoice(language: "el-GR")
            ?? AVSpeechSynthesisVoice(language: "el")
            ?? AVSpeechSynthesisVoice(language: "en-US")

        let utt = AVSpeechUtterance(string: greekLetterSound)
        utt.voice = voice
        utt.rate  = 0.5
        tts.speak(utt)
    }
}



#Preview {
        AlphabetDiphthongCardView(
            letter: "αί",
            readsAsText: "э",
            greekText: "Αρχαίος",
            russianText: "Еще буква «άλφα» участвует в буквосочетаниях называемых “дифтонги”. Это сочетания двух гласных, которые произносятся как один слог и один звук.",
            greekLetterSound: "Αρχαίος",
            translation: "Древний"
        )
    }
