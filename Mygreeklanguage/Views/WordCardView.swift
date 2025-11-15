import SwiftUI
import AVFoundation

struct WordCardView: View {
    @EnvironmentObject var store: WordStore
    @EnvironmentObject var router: Router
    
    let word: Word
//    @Environment(\.dismiss) var dismiss
    @State private var navigateToEdit = false
    @State private var currentWord: Word
    private let speechSynthesizer = AVSpeechSynthesizer()
    private let synthesizerDelegate = SpeechSynthesizerDelegate()
    private var isFavorite: Bool {
        // ищем слово в store по id и берём у него isFavorite
        store.words.first(where: { $0.id == currentWord.id })?.isFavorite
        ?? currentWord.isFavorite
    }
    
    init(word: Word) {
            self.word = word
            _currentWord = State(initialValue: word)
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
                            .overlay(RoundedRectangle(cornerRadius: 12)
                                .stroke(Color("SearchWordForm"), lineWidth: 0.5)
                            )
                            
                        VStack(alignment: .leading, spacing: 0) {
                            // MARK: - БЛОК КАРТИНКИ
                            if let data = currentWord.imageData, let ui = UIImage(data: data) {
                                // 1️⃣ Пользовательская картинка
                                Image(uiImage: ui)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(maxHeight: 230)
                                    .clipped()
                                    .overlay(
                                        Rectangle()
                                            .frame(height: 0.3)
                                            .foregroundColor(Color("SearchWordForm")), alignment: .bottom
                                    )
                                    .cornerRadius(12, corners: [.topLeft, .topRight])
                                                                
                            } else if let name = currentWord.imageName {
                                // 2️⃣ Картинка из Assets
                                Image(name)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(maxHeight: 230)
                                    .clipped()
                                    .overlay(
                                        Rectangle()
                                            .frame(height: 0.3)
                                            .foregroundColor(Color("SearchWordForm")), alignment: .bottom
                                    )
                                    .cornerRadius(12, corners: [.topLeft, .topRight])
                                                                
                            } else if let symbol = currentWord.systemImageName {
                                // 3️⃣ Системная иконка SF Symbol
                                ZStack {
                                    Rectangle()
                                        .fill(Color("SearchWordTextFieldColor"))
                                        .frame(height: 180)
                                    Image(systemName: symbol)
                                        .font(.system(size: 72, weight: .regular))
                                        .foregroundColor(Color("MenuTextBlue"))
                                }
                                .frame(maxWidth: .infinity)
                                .overlay(
                                    Rectangle()
                                        .frame(height: 0.3)
                                        .foregroundColor(Color("SearchWordForm")), alignment: .bottom
                                )
                                .cornerRadius(12, corners: [.topLeft, .topRight])
                            }
                                
                    // MARK: - Заголовок и избранное

                                HStack(alignment: .top) {
                                    
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(currentWord.greek)
                                            .font(.custom("GentiumBookPlus-Bold", size: 20))
                                            .foregroundColor(Color("MenuTextBlue"))
                                        
                                        Text(currentWord.translation)
                                            .font(.custom("UbuntuCondensed-Regular", size: 18))
                                            .foregroundColor(Color("MenuButtonFill"))
                                    }
                                    
                                    Spacer()
                                    
                                    
                                    
                                    Button {
                                        store.toggleFavorite(for: currentWord)
                                    } label: {
                                        Image(isFavorite ? "Star" : "NotChosenWord")
                                            .resizable()
                                            .frame(width: 24, height: 24)
                                            .padding(.top, 18)
                                    }
                                }
                                
                                .padding(.horizontal)
                                .padding(.top, 14)
                                .padding(.bottom, 20)
                                
                            }
                        }

                            // Транскрипция
                        // Блок транскрипции + иконка озвучки
                        HStack {
                            if let transcription = currentWord.transcription, !transcription.isEmpty {
                                Text("/\(transcription)/")
                                    .font(.custom("UbuntuCondensed-Regular", size: 20))
                                    .foregroundColor(Color("MenuTextBlue"))
                                
                                Spacer()

                                Button(action: {
                                    speak(text: currentWord.greek)
                                }) {
                                    Image(systemName: "speaker.wave.2.fill")
                                        .foregroundColor(Color("MenuTextBlue"))
                                        .padding(.trailing, -4)
                                }
                            } else {
                                Button {
                                    speak(text: currentWord.greek)
                                } label: {
                                    Image(systemName: "speaker.wave.2.fill")
                                        .foregroundColor(Color("MenuTextBlue"))
                                }
                            }
                        }
                        .padding(.horizontal)

                            
                            // Определения
                            if let definitionGr = currentWord.definitionGr,
                               let definitionRus = currentWord.definitionRus {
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
                            if !currentWord.examples.isEmpty {
                                VStack(alignment: .leading, spacing: 8) {
                                    ForEach(currentWord.examples, id: \.self) { example in
                                        HStack(spacing: 8) {
                                            Image("IconPoint")
                                                .resizable()
                                                .interpolation(.high)
                                                .frame(width: 16, height: 14)
                                            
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
            
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button { router.pop() } label: {
                        Image("Back")
                            .resizable()
                            .frame(width: 13, height: 20)
                            .padding(.leading, 18)
                        }
                    }
                    
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Menu {
                            Button {
                                navigateToEdit = true
                            } label: {
                                Label {
                                    Text("редактировать")
                                } icon: {
                                    Image("IconEdit")
                                }
                            }
                            if currentWord.isUserWord {
                                Button(role: .destructive) {
                                    store.removeWord(currentWord)
                                    router.pop()
                                } label: {
                                    Label { Text("удалить") } icon: { Image("IconTrash_svg") }
                                }
                            }
                        } label: {
                            Image("IconMenu")
                                .resizable()
                                .frame(width: 24, height: 24)
                                .padding(.trailing, 18)
                        }
                    }
                }
                .navigationDestination(isPresented: $navigateToEdit) {
                    AddWordView(wordToEdit: currentWord)
                }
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

            let utter = AVSpeechUtterance(string: text)
                    utter.voice = AVSpeechSynthesisVoice(language: "el-GR")
                    utter.rate = 0.5
                    if speechSynthesizer.isSpeaking { speechSynthesizer.stopSpeaking(at: .immediate) }
            speechSynthesizer.speak(utter)
        }
    }
    
    


#Preview {
    let sampleWord = Word(
        greek: "Καλημέρα",
        translation: "Доброе утро",
        transcription: "ka.liˈme.ra",
        definitionRus: "Приветствие, используемое утром.",
        definitionGr: "Χαιρετισμός που χρησιμοποιείται το πρωί.",
        examples: ["Καλημέρα! Πώς είσαι;", "Καλημέρα σας, κύριε!"],
        image: UIImage(named: "SampleImage")
    )
    WordCardView(word: sampleWord)
            .environmentObject(WordStore.preview)
}


