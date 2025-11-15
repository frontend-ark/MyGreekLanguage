//
//  AlphabetBravoView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 04.11.2025.
//

import SwiftUI

struct AlphabetBravoView: View {
    @EnvironmentObject var router: Router
    @State private var lessons: [Lesson] = loadLessons()

    // входные данные для экрана (можешь прокидывать из предыдущего шага)
    let letter: String                 // "άλφα"
    let greekText: String              // "Αυτό ήταν υπέροχο!"
    let russianText: String            // "Это было замечательно!"
    
    /// Если хочешь кастомный переход дальше — передай обработчик.
    /// По умолчанию возвращаемся в меню алфавита.
    var onContinue: (() -> Void)? = nil

    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            let height = geo.size.height

            ZStack {
                // фон как на предыдущих карточках
                Image("LessonView")
                    .resizable()
                    .scaledToFill()
                    .clipped()
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    // header
                    HStack {
                        Button {
                            router.pop()
                        } label: {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(Color("DeepNavy"))
                        }
                        Spacer()
                        Text(letter)
                            .font(.custom("UbuntuCondensed-Regular", size: 28))
                            .foregroundColor(Color("DeepNavy"))
                        Spacer()
                        // пустой плейсхолдер для симметрии с кнопкой назад
                        Color.clear.frame(width: 24, height: 24)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 8)

//                    Spacer(minLength: height * 0.02)

                    // BUBBLE (греческий, активный)
                    LessonBubble(
                        text: greekText,
                        language: "el-GR",
                        showSpeaker: true,
                        style: .greek
                    )
                    .padding(.horizontal, 24)

                    // BUBBLE (русский, вторичный)
                    LessonBubble(
                        text: russianText,
                        language: "ru-RU",
                        showSpeaker: true,
                        style: .russian
                    )
                    .padding(.horizontal, 24)
                    .padding(.top, 11)

//                    Spacer()

                    // философ, лёгкий прыжок
                    Image("PhilosopherHappy") // у тебя уже используется такой ассет
                        .resizable()
                        .scaledToFit()
                        .frame(width: width * 0.9)
//                        .modifier(JumpAnimation())

                    // CTA: идти дальше
//                    Button(action: {
//                        if let onContinue {
//                            onContinue()
//                        } else {
//                            // дефолт: назад в меню алфавита
//                            router.popToRoot()
//                            router.push(.alphabetMenu)
//                        }
//                    }) {
//                        Text("Идти дальше")
//                            .font(.system(size: 20, weight: .semibold))
//                            .foregroundColor(.white)
//                            .frame(maxWidth: .infinity)
//                            .padding(.vertical, 16)
//                            .background(
//                                RoundedRectangle(cornerRadius: 18, style: .continuous)
//                                    .fill(Color("DeepNavy"))
//                            )
//                            .shadow(color: .black.opacity(0.12), radius: 10, y: 4)
//                    }
//                    .buttonStyle(.plain)
                    .padding(.horizontal, 24)
                    .padding(.top, 50)
                    .padding(.bottom, 24)
                    
                }
                
                
            }
            
            .frame(width: width, height: height)
            
        }
        
        
    }
    
}
    

// лёгкая «радостная» анимация (0.9 сек цикл, как просила ранее)
//private struct JumpAnimation: ViewModifier {
//    @State private var up = false
//    func body(content: Content) -> some View {
//        content
//            .offset(y: up ? -8 : 0)
//            .scaleEffect(up ? 1.03 : 1.0)
//            .animation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true), value: up)
//            .onAppear { up = true }
//    }
//}

// Preview
#Preview {
    AlphabetBravoView(
        letter: "άλφα",
        greekText: "Αυτό ήταν υπέροχο! Ας εξασκηθούμε λίγο ακόμα!",
        russianText: "Это было замечательно! Давай потренируемся еще!"
    )
    .environmentObject(Router())
}
