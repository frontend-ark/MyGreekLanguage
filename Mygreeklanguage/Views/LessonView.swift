
import SwiftUI

struct LessonView: View {
    let lesson: Lesson
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var router: Router
    
    @State private var currentIndex = 0

    var body: some View {

            ZStack() {
                Color("MenuIslandColor")
                    .ignoresSafeArea()
                
                VStack() {
                    if lesson.cards.isEmpty {
                        Text("❌ Нет карточек для этого урока")
                            .foregroundColor(.red)
                            .padding()
                    } else if currentIndex < lesson.cards.count {
                        LessonCardView(card: lesson.cards[currentIndex])
                                
                        Button("Идти дальше") {
                            withAnimation {
                                currentIndex += 1
                            }
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color("LessonButtonContinue"))
                        .cornerRadius(10)
                        .padding(.horizontal, 50)
                        .padding(.bottom, 10)
                                
                        } else {
                            Text("🎉 Урок завершён!")
                                .font(.title)
                        }
                }
                
            }
            .navigationBarBackButtonHidden(true) // убираем системную кнопку
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                        Button {
                            dismiss() // возвращает назад
                        } label: {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(Color("SearchWordMenuGreekText"))
                        }
                  
                    }
                ToolbarItem(placement: .principal) {
                    Text(lesson.title).font(.headline).foregroundColor(Color("SearchWordMenuGreekText"))
                }
            }
        
        .onAppear {
            print("🟢 Загружен урок: \(lesson.title), карточек: \(lesson.cards.count)")
            
        }
        
    }
}

#Preview {
    
    let word1 = UUID(uuidString: "489de46b-e0dd-42c5-9c86-eefe7aaa4081")!
    let word2 = UUID(uuidString: "04bf1467-3cef-4870-b1f7-1ba67eed4b80")!
    let word3 = UUID(uuidString: "6854cba3-bb7c-4bf7-81ad-920c72ea9aa0")!
    
    let cards: [LessonCard] = [
           LessonCard(
               type: "intro",
               sign: "Α",
               greek: "Γεια σας! Ας μελετήσουμε το γράμμα άλφα.",
               russian: "Здравствуйте! Давайте изучим букву Альфа.",
               image: nil,
               sound: "Άλφα",
               phrase: nil,
               translation: nil,
               transcription: nil,
               wordId: nil,
               readsAs: nil
           ),
           LessonCard(
               type: "sound",
               sign: "Α",
               greek: "Μαμά",
               russian: """
                        Буква «άλφα»
                        в греческом языке читается
                        так же как и русская 
                        «а» в слове «мама».
                        
                        Кстати по-гречески «мама» 
                        пишется похоже, но читается
                        с ударением на другой слог.
                        """,
               image: nil,
               sound: "Μαμά",
               phrase: nil,
               translation: "Мама",
               transcription: "/ma.ma/",
               wordId: nil,
               readsAs: nil
           ),
           LessonCard(
               type: "bravo",
               sign: nil,
               greek: "Αυτό ήταν υπέροχο! Ας εξασκηθούμε λίγο ακόμα!",
               russian: "Это было замечательно! Давай потренируемся еще!",
               image: nil,
               sound: "Αυτό ήταν υπέροχο! Ας εξασκηθούμε λίγο ακόμα!",
               phrase: nil,
               translation: nil,
               transcription: nil,
               wordId: nil,
               readsAs: nil
           ),
           LessonCard(
                type: "word",
                sign: nil,
                greek: nil,
                russian: nil,
                image: nil,
                sound: nil,
                phrase: nil,
                translation: nil,
                transcription: nil,
                wordId: word1,
                readsAs: nil
           ),
           LessonCard(
                type: "word",
                sign: nil,
                greek: nil,
                russian: nil,
                image: nil,
                sound: nil,
                phrase: nil,
                translation: nil,
                transcription: nil,
                wordId: word2,
                readsAs: nil
           ),
           LessonCard(
                type: "word",
                sign: nil,
                greek: nil,
                russian: nil,
                image: nil,
                sound: nil,
                phrase: nil,
                translation: nil,
                transcription: nil,
                wordId: word3,
                readsAs: nil
           ),
           LessonCard(
                type: "diphthong",
                sign: "αί",
                greek: "Αρχαίος",
                russian: "Еще буква «άλφα» участвует в буквосочетаниях называемых “дифтонги”. Это сочетания двух гласных, которые произносятся как один слог и один звук.",
                image: nil,
                sound: "Αρχαίος",
                phrase: nil,
                translation: "Древний",
                transcription: nil,
                wordId: word3,
                readsAs: "э"
           )
           
       ]
       
       let lesson = Lesson(
           letter: "Α",
           title: "άλφα",
           cards: cards
       )

       
        NavigationStack {
           LessonView(lesson: lesson)
               .environmentObject(Router())
               .environmentObject(WordStore.preview)
       }
}
