//
//  AlphabetWordCardView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 09.11.2025.
//

import SwiftUI
import AVFoundation

struct AlphabetWordCardView: View {
    @EnvironmentObject private var store: WordStore
    
    let card: LessonCard
    @Environment(\.dismiss) var dismiss
//    @State private var navigateToEdit = false
//    @State private var currentWord: Word
    private let speechSynthesizer = AVSpeechSynthesizer()
    private let synthesizerDelegate = SpeechSynthesizerDelegate()
//    private var isFavorite: Bool {
//        // ищем слово в store по id и берём у него isFavorite
//        store.words.first(where: { $0.id == currentWord.id })?.isFavorite
//        ?? currentWord.isFavorite
//    }
    
//    init(word: Word) {
//            self.word = word
//            _currentWord = State(initialValue: word)
//        }
    // MARK: - Резолвим слово из стора или из полей карточки
    
    private var lessonWord: Word {
        if let id = card.wordId, let w = store.words.first(where: { $0.id == id }) {
            return w
        }
        return Word(
            greek: card.greek ?? "—",
            translation: card.translation ?? (card.russian ?? "—"),
            transcription: card.transcription,
            definitionRus: nil,
            definitionGr: nil,
            examples: [],
            image: card.image.flatMap { UIImage(named: $0) },
            isFavorite: false,
            isUserWord: false
        )
    }
    
    var body: some View {
        ZStack {
            Color("MenuIslandColor")
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 25) {
                    
                    ZStack(alignment: .bottomTrailing) {
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(Color("SearchWordTextFieldColor"))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color("SearchWordForm"), lineWidth: 0.5)
                            )
                        
                        // Картинка, если есть
                        VStack(alignment: .leading, spacing: 0) {
                            if let image = lessonWord.image {
                                Image(uiImage: image)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                
                                    .frame(maxHeight: 230)
                                    .clipped()
                                    .overlay(
                                        Rectangle()
                                            .frame(height: 0.3)
                                            .foregroundColor(Color("SearchWordForm")),
                                        alignment: .bottom
                                    )
                                    .cornerRadius(12, corners: [.topLeft, .topRight])
                            }
                            
                            HStack(alignment: .top) {
                                // Заголовок и перевод
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(lessonWord.greek)
                                        .font(.custom("GentiumBookPlus-Bold", size: 20))
                                        .foregroundColor(Color("MenuTextBlue"))
                                    
                                    Text(lessonWord.translation)
                                        .font(.custom("UbuntuCondensed-Regular", size: 18))
                                        .foregroundColor(Color("MenuButtonFill"))
                                }
                                
                                Spacer()
                                
                                //                                    Button(action: {
                                //                                        store.toggleFavorite(for: currentWord)
                                ////                                        currentWord.isFavorite.toggle()
                                //                                    }) {
                                //                                        Image(isFavorite ? "Star" : "NotChosenWord")
                                //                                            .resizable()
                                //                                            .frame(width: 24, height: 24)
                                //                                            .padding(.top, 18)
                                //                                    }
                            }
                            .padding(.horizontal)
                            .padding(.top, 14)
                            .padding(.bottom, 20)
                        }
                    }
                    
                    // Блок транскрипции + иконка озвучки
                    HStack {
                        if let transcription = lessonWord.transcription, !transcription.isEmpty {
                            Text("/\(transcription)/")
                                .font(.custom("UbuntuCondensed-Regular", size: 20))
                                .foregroundColor(Color("MenuTextBlue"))
                            
                            Spacer()
                            
                            Button(action: {
                                speak(text: lessonWord.greek)
                            }) {
                                Image(systemName: "speaker.wave.2.fill")
                                    .foregroundColor(Color("MenuTextBlue"))
                                    .padding(.trailing, -4)
                            }
                        } else {
                            Button(action: {
                                speak(text: lessonWord.greek)
                            }) {
                                Image(systemName: "speaker.wave.2.fill")
                                    .foregroundColor(Color("MenuTextBlue"))
                            }
                        }
                    }
                    .padding(.horizontal)
                    
                    
                    // Определения
                    if let definitionGr = lessonWord.definitionGr,
                       let definitionRus = lessonWord.definitionRus {
                        VStack(alignment: .leading, spacing: 4) {
                            Divider()
                            VStack(alignment: .leading, spacing: 10) {
                                Text(definitionGr)
                                    .font(.custom("GentiumBookPlus", size: 20))
                                    .foregroundColor(Color("MenuTextBlue"))
                                Text(definitionRus)
                                    .font(.custom("UbuntuCondensed-Regular", size: 18))
                                    .foregroundColor(Color("MenuButtonFill"))
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 8)
                            Divider()
                        }
                    }
                    
                    // Примеры
                    if !lessonWord.examples.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(lessonWord.examples, id: \.self) { example in
                                HStack(spacing: 8) {
                                    Image("IconPoint")
                                        .resizable()
                                        .interpolation(.high)
                                        .frame(width: 14, height: 14)
                                    Text(example)
                                        .font(.custom("GentiumBookPlus", size: 18))
                                        .foregroundColor(Color("SearchWordEnter"))
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    Spacer(minLength: 40)
                }
                .padding()
            }
        }
        
        //            .navigationBarBackButtonHidden(true)
        //            .toolbar {
        //                ToolbarItem(placement: .navigationBarLeading) {
        //                    Button(action: { dismiss() }) {
        //                        Image("Back")
        //                            .resizable()
        //                            .frame(width: 13, height: 20)
        //                            .padding(.leading, 18)
        //                        }
        //                    }
        //
        //                    ToolbarItem(placement: .navigationBarTrailing) {
        //                        Menu {
        //                            Button {
        //                                navigateToEdit = true
        //                            } label: {
        //                                Label {
        //                                    Text("редактировать")
        //                                } icon: {
        //                                    Image("IconEdit")
        //                                }
        //                            }
        //                            if currentWord.isUserWord {
        //                                Button(role: .destructive) {
        //                                    store.removeWord(currentWord)
        //                                    dismiss()
        //                                } label: {
        //                                    Label {
        //                                        Text("удалить")
        //                                    } icon: {
        //                                        Image("IconTrash_svg")
        //                                    }
        //                                }
        //                            }
        //                        } label: {
        //                            Image("IconMenu")
        //                                .resizable()
        //                                .frame(width: 24, height: 24)
        //                                .padding(.trailing, 18)
        //                        }
        //                    }
        //                }
        //                .navigationDestination(isPresented: $navigateToEdit) {
        //                    AddWordView(wordToEdit: currentWord)
        //                }
        //            }
        .onAppear {
            do {
                try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
                try AVAudioSession.sharedInstance().setActive(true)
                print("✅ Аудиосессия активирована с категорией .playback")
            } catch {
                print("❌ Не удалось активировать аудиосессию: \(error.localizedDescription)")
            }
            
            speechSynthesizer.delegate = synthesizerDelegate
            
            for voice in AVSpeechSynthesisVoice.speechVoices() {
                print("🗣 \(voice.name) — \(voice.language) — \(voice.identifier)")
            }
        }
    }
        
    

        private func speak(text: String) {
//            guard let melinaVoice = AVSpeechSynthesisVoice(identifier: "com.apple.voice.enhanced.el-GR.Melina") else {
//                print("❌ Голос Melina (el-GR) не найден.")
//                return
//            }
//
//            let utterance = AVSpeechUtterance(string: text)
//            utterance.voice = melinaVoice
//            utterance.rate = 0.5
//
//            // проверим, действительно ли синтезатор инициализирован
//            if speechSynthesizer.isSpeaking {
//                print("🔁 Уже идёт озвучка. Останавливаю.")
//                speechSynthesizer.stopSpeaking(at: .immediate)
//            }
//
//            speechSynthesizer.speak(utterance)
            
            // Брать конкретный identifier Melina рискованно — он может отсутствовать на девайсе.
            // Используем язык el-GR: система сама подберёт доступный голос.
            
            let utter = AVSpeechUtterance(string: text)
                    utter.voice = AVSpeechSynthesisVoice(language: "el-GR")
                    utter.rate = 0.5
                    if speechSynthesizer.isSpeaking { speechSynthesizer.stopSpeaking(at: .immediate) }
            speechSynthesizer.speak(utter)
        }
    }
    


//
// MARK: - PREVIEWS
//


//#Preview {
//    let sampleWord = Word(
//        greek: "Καλημέρα",
//        translation: "Доброе утро",
//        transcription: "ka.liˈme.ra",
//        definitionRus: "Приветствие, используемое утром.",
//        definitionGr: "Χαιρετισμός που χρησιμοποιείται το πρωί.",
//        examples: ["Καλημέρα! Πώς είσαι;", "Καλημέρα σας, κύριε!"],
//        image: UIImage(named: "SampleImage")
//    )
//    AlphabetWordCardView(word: sampleWord)
//            .environmentObject(WordStore.preview)
//}


#Preview("Word by UUID from words.json") {
    // берём один из UUID из твоего JSON урока
    let id = UUID(uuidString: "489de46b-e0dd-42c5-9c86-eefe7aaa4081")!

    let card = LessonCard(
        type: "word",
        sign: nil,
        greek: nil,
        russian: nil,
        image: nil,
        sound: nil,
        phrase: nil,
        translation: nil,
        transcription: nil,
        wordId: id,
        readsAs: nil
    )

    return AlphabetWordCardView(card: card)
        .environmentObject(WordStore.preview) // стор подтянет words.json из бандла
}
