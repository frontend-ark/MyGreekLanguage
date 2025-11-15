import SwiftUI
import PhotosUI

struct AddWordView: View {
    @EnvironmentObject var store: WordStore
    @EnvironmentObject var router: Router

    let wordToEdit: Word?
    
    @State private var greekText: String = ""
    @State private var translationText: String = ""
    @State private var transcriptionText: String = ""
    @State private var definitionRusText: String = ""
    @State private var definitionGrText: String = ""
    @State private var examples: [String] = []
    @State private var newExampleText: String = ""

    @State private var selectedImage: UIImage?
    @State private var imageItem: PhotosPickerItem?
    @State private var showImagePicker = false

    @FocusState private var focusedField: Field?

    enum Field {
        case greek, translation, transcription, definitionRus, definitionGr
    }
    

    let addWordWavesBack: [WaveLayer] = [
        WaveLayer(color: Color(red: 2/255, green: 77/255, blue: 134/255), duration: 6, offsetY: -5, opacity: 0.7),
        WaveLayer(color: Color(red: 205/255, green: 216/255, blue: 221/255), duration: 9, offsetY: -15, opacity: 0.95)
    ]

    let addWordWaves: [WaveLayer] = [
        WaveLayer(color: Color(red: 2/255, green: 77/255, blue: 134/255), duration: 7, offsetY: -5, opacity: 0.7),
        WaveLayer(color: Color(red: 2/255, green: 77/255, blue: 134/255), duration: 8, offsetY: -25, opacity: 0.9),
        WaveLayer(color: Color(red: 205/255, green: 216/255, blue: 221/255), duration: 9, offsetY: -50, opacity: 0.7)
    ]
    
    init(wordToEdit: Word? = nil) {
            self.wordToEdit = wordToEdit
        // Инициализация текстов
            _greekText = State(initialValue: wordToEdit?.greek ?? "")
            _translationText = State(initialValue: wordToEdit?.translation ?? "")
            _transcriptionText = State(initialValue: wordToEdit?.transcription ?? "")
            _definitionRusText = State(initialValue: wordToEdit?.definitionRus ?? "")
            _definitionGrText = State(initialValue: wordToEdit?.definitionGr ?? "")
            _examples = State(initialValue: wordToEdit?.examples ?? [])

            if let imageData = wordToEdit?.imageData,
               let uiImage = UIImage(data: imageData) {
                _selectedImage = State(initialValue: uiImage)
            } else {
                _selectedImage = State(initialValue: nil)
            }
        
//        let appearance = UINavigationBarAppearance()
//            appearance.configureWithTransparentBackground() // ← делаем фон прозрачным
//            appearance.backgroundColor = UIColor(named: "MenuIslandColor") // ← заливаем нужным цветом
//            appearance.backgroundEffect = UIBlurEffect(style: .light)
//            appearance.shadowColor = nil
//
//            UINavigationBar.appearance().standardAppearance = appearance
//            UINavigationBar.appearance().scrollEdgeAppearance = appearance
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Color("MenuIslandColor").ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                
                VStack(spacing: 24) {
                    
                    formContent
                        .padding(.bottom, 240)
                    
                }
                .frame(maxWidth: .infinity)
            }

            backgroundWaves
        }
        .toolbar { toolbarContent }
        .photosPicker(isPresented: $showImagePicker, selection: $imageItem, matching: .images)
        .onChange(of: imageItem) {
            if let item = imageItem {
                Task {
                    if let data = try? await item.loadTransferable(type: Data.self),
                       let uiImage = UIImage(data: data) {
                        selectedImage = uiImage
                    }
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbarBackground(.visible, for: .navigationBar)         
        .toolbarBackground(Color("MenuIslandColor"), for: .navigationBar)
    }

    private var backgroundWaves: some View {
        ZStack(alignment: .bottom) {
            WaveView(layers: addWordWavesBack)
                .frame(height: 180)
                .offset(y: 80)
            WaveView(layers: addWordWaves)
                .frame(height: 180)
                .offset(y: 80)
        }
    }

    private var formContent: some View {
        VStack(spacing: 24) {
            imagePickerBlock
            inputFieldsBlock
            examplesBlock
        }
        .padding(.horizontal)
        .padding(.top, 0.5)
    }

    private var imagePickerBlock: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color("SearchWordForm"), lineWidth: 0.5)
                .frame(height: 180)
            if let image = selectedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 180)
                    .clipped()
                    .cornerRadius(12)
                    .onTapGesture {
                        imageItem = nil
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            showImagePicker = true
                        }
                    }
                    .contextMenu {
                        Button(role: .destructive) {
                            selectedImage = nil
                            imageItem = nil
                        } label: {
                            Label("Удалить картинку", systemImage: "trash")
                        }
                    }
            } else {
                VStack(spacing: 8) {
                    Image("IconImage")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .opacity(0.4)
                    Text("Загрузи подходящую картинку")
                        .foregroundColor(Color("SearchWordForm"))
                        .font(.custom("UbuntuCondensed-Regular", size: 16))
                        .opacity(0.4)
                }
                .onTapGesture {
                    showImagePicker = true
                }
            }
        }
    }

    private var inputFieldsBlock: some View {
        Group {
            CustomTextField(placeholder: "Введи слово которое хочешь выучить", text: $greekText)
                
                .focused($focusedField, equals: .greek)
            CustomTextField(placeholder: "Введи перевод", text: $translationText)
                .focused($focusedField, equals: .translation)
            CustomTextField(placeholder: "Введи транскрипцию", text: $transcriptionText)
                .focused($focusedField, equals: .transcription)
            CustomTextField(placeholder: "Введи определение на русском", text: $definitionRusText)
                .focused($focusedField, equals: .definitionRus)
            CustomTextField(placeholder: "Введи определение на греческом", text: $definitionGrText)
                .focused($focusedField, equals: .definitionGr)
        }
    }

    private var examplesBlock: some View {
        VStack(spacing: 12) {
            ForEach(examples.indices, id: \.self) { index in
                HStack(alignment: .top) {
                    CustomTextField(
                        placeholder: "Пример",
                        text: Binding(
                            get: { examples[index] },
                            set: { examples[index] = $0 }
                        )
                    )
                    Button(action: {
                        examples.remove(at: index)
                    }) {
                        Image("IconTrash")
                            .resizable()
                            .frame(width: 23, height: 23)
                            .padding(.top, 9)
                    }
                }
            }

            if examples.count < 5 {
                HStack(alignment: .top) {
                    CustomTextField(placeholder: "Пример", text: $newExampleText)
                    Button(action: {
                        let trimmed = newExampleText.trimmingCharacters(in: .whitespacesAndNewlines)
                        if !trimmed.isEmpty {
                            examples.append(trimmed)
                            newExampleText = ""
                        }
                    }) {
                        Image("IconPlus")
                            .resizable()
                            .frame(width: 22, height: 25)
                            .padding(.top, 5)
                    }
                }
            }
        }
    }

    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .navigationBarLeading) {
            Button { router.pop() } label: {
                Image("Back")
                    .resizable()
                    .frame(width: 13, height: 20)
                    .padding(.leading, 18)
            }
        }
        ToolbarItem(placement: .principal) {
            Text("Προσθέστε μια λέξη")
                .font(.custom("GentiumBookPlus", size: 24))
                .foregroundColor(Color("GreekWaterBlue"))
                .padding(.bottom, 12)
        }
        ToolbarItem(placement: .navigationBarTrailing) {
            Button(action: {
                saveOrUpdateWord()
            }) {
                Image("IconDone")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .padding(.trailing, 18)
            }
        }
    }

    private func saveOrUpdateWord() {
        guard !greekText.trimmingCharacters(in: .whitespaces).isEmpty,
              !translationText.trimmingCharacters(in: .whitespaces).isEmpty else {
            return
        }

        let newWord = Word(
            id: wordToEdit?.id ?? UUID(),
            greek: greekText,
            translation: translationText,
            transcription: transcriptionText.isEmpty ? nil : transcriptionText,
            definitionRus: definitionRusText.isEmpty ? nil : definitionRusText,
            definitionGr: definitionGrText.isEmpty ? nil : definitionGrText,
            examples: examples.filter { !$0.isEmpty },
            image: selectedImage,
            isFavorite: wordToEdit?.isFavorite ?? false
        )
        if wordToEdit != nil {
                store.updateWord(newWord) // ← нужно реализовать эту функцию
            } else {
                store.addWord(newWord)
            }
        router.pop()
    }
    
}

#Preview {
    let store = WordStore()
    return NavigationStack {
        AddWordView() // режим добавления
    }
    .environmentObject(store)
    .environmentObject(Router())
}

