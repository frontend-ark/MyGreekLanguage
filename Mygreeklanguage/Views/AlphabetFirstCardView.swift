
import SwiftUI
import AVFoundation

struct AlphabetFirstCardView: View {
    @EnvironmentObject var router: Router
    @State private var lessons: [Lesson] = loadLessons()
    
    let letter: String
    let greekText: String
    let russianText: String
    let greekLetterSound: String

    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            let height = geo.size.height
            
            ZStack()  {
                // 🌊 Фон
                Image("LessonView_1")
                    .resizable()
                    .scaledToFill()
                    .clipped()
                    .ignoresSafeArea()
                // 🏔 Первый слой фона
                //                Image("LessonBackground_1")
                //                    .resizable()
                ////                    .scaledToFill()
                //                    .padding(.top, height * 0.22)
                ////                    .frame(width: width, height: height)
                ////                    .offset(y: height * 0.2)
                //
                //                // 🌲 Деревья
                //                Image("Сypress_1")
                //                    .resizable()
                //                    .scaledToFit()
                //                    .frame(height: height * 0.2)
                //                    .offset(x: width * 0.33, y: -height * 0.285)
                //
                //                Image("Сypress_2")
                //                    .resizable()
                //                    .scaledToFit()
                //                    .frame(height: height * 0.28)
                //                    .offset(x: width * 0.43, y: -height * 0.32)
                //
                //                // 🏔 Второй слой фона
                //                Image("LessonBackground_2")
                //                    .resizable()
                //                    .padding(.top, height * 0.37)
                //                    .scaledToFill()
                //                    .frame(width: width, height: height)
                //                    .offset(y: height * 0.28)
                
                // 📊 Контент
                VStack {
                    Spacer(minLength: height * 0.01)
                    Image("Philosopher")
                        .resizable()
                        .scaledToFit()
                        .frame(width: width * 0.35)
                        .padding(.trailing, width * 0.6)
                        .padding(.bottom, width * 0.42)
                    Spacer()
                }
                .frame(width: width, height: height)
                .zIndex(0)
                //                VStack {
                //                    Spacer(minLength: height * 0.1)
                ////                    ZStack {
                //
                //                        // Философ
                //                        Image("Philosopher")
                //                            .resizable()
                //                            .scaledToFit()
                //                            .frame(width: width * 0.32)
                //                    Spacer(minLength: height * 0.04)
                //                            .offset(x: -width * 0.32, y: width * 0.37)
                
                 //Кнопка на табличке
                
//                  Button(action: {
//                   speakLetter()
//                    }) {
//                     Text(letter)
//                      .font(.custom("Arial-BoldMT", size: width * 0.07))
//                       .foregroundColor(Color("Color_457487"))
//                       .frame(width: 50, height: 50)
//                       .background(Color.white)
//                        .clipShape(RoundedRectangle(cornerRadius: 8))
//                        .overlay(
//                         RoundedRectangle(cornerRadius: 8)
//                         .stroke(Color.gray.opacity(0.5), lineWidth: 1)
//                      )
//                     }
//                    .zIndex(2)
//                    .padding(.trailing, height * 0.235)
//                    .padding(.bottom, height * 0.47)
                
                VStack {
                    Spacer(minLength: height * 0.35)
                    // 💬 Пузырьки речи
                    VStack(spacing: 12) {
//                        LessonSpeechBubble(text: greekText, language: "el-GR")
//                        LessonSpeechBubble(text: russianText, language: "ru-RU")
                        
                        LessonBubble(
                        text: greekText,
                        language: "el-GR",
                        showSpeaker: true,
                        style: .greek
                    )
                        LessonBubble(
                            text: russianText,
                            language: "ru-RU",
                            showSpeaker: false,
                            style: .russian
                        )
                    }
//                    .padding(.bottom, height * 0.03)
                    
                    .padding(.horizontal)
                            .zIndex(1) // 🔑 выше философа

                            Spacer()
                    
                    // 🟢 Кнопка
//                    Button(action: {
//                        // переход к следующей карточке
//                    }) {
//                        Text("Попробовать произнести")
//                            .font(.headline)
//                            .foregroundColor(.white)
//                            .padding()
//                            .frame(maxWidth: .infinity)
//                            .background(Color("Grass"))
//                            .clipShape(RoundedRectangle(cornerRadius: 10))
//                    }
//                    .padding(.horizontal)
//                    .padding(.bottom, height * 0.2)
                }
                .frame(width: width, height: height)
                
                //                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
            }
        }
          
//        }
//        .ignoresSafeArea()
//        .border(Color.red, width: 2)
    }
       

    private func speakLetter() {
        let utterance = AVSpeechUtterance(string: greekLetterSound)
        utterance.voice = AVSpeechSynthesisVoice(language: "el-GR")
        utterance.rate = 0.5
        AVSpeechSynthesizer().speak(utterance)
    }
}


#Preview {
    AlphabetFirstCardView(
        letter: "Α",
        greekText: "Γεια σας! Ας μελετήσουμε το γράμμα άλφα.",
        russianText: "Здравствуйте! Давайте изучим букву Альфа.",
        greekLetterSound: "Άλφα"
    )
}

