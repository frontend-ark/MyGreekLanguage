
// AlphabetMenuView.swift
import SwiftUI

// Тестовые иконки — можно вынести в отдельный файл позже
let iconItems: [IconItem] = [
    IconItem(imageName: "IconHorses", label: "Α α - άλογα", description: "Άλογα - Лошади", x: 0.32, y: 0.042, letter: "Α", scale: 1.0,
             textOffsetX: -12,
             textOffsetY: -7),
    IconItem(imageName: "IconLibrary", label: "Β β - βήτα", description: "Βιβλιοθήκη - Библиотека", x: 0.8, y: 0.09, letter: "Β", scale: 1.0,
             textOffsetX: 0,
             textOffsetY: 0),
    IconItem(imageName: "IconBridge", label: "Γ γ - γάμμα", description: "Γέφυρα – Мост", x: 0.47, y: 0.141, letter: "Γ", scale: 0.65,
             textOffsetX: -80,
             textOffsetY: -14),
    IconItem(imageName: "IconCourt", label: "Δ δ - δέλτα", description: "Δικαστήριο – Суд", x: 0.79, y: 0.18, letter: "Δ", scale: 1.0,
             textOffsetX: 0,
             textOffsetY: 0),
    IconItem(imageName: "IconOliveTrees", label: "Ε ε - έψιλον", description: "Ελιά - Олива", x: 0.31, y: 0.23, letter: "Ε", scale: 0.95,
             textOffsetX: 0,
             textOffsetY: 0)
]

struct AlphabetMenuView: View {
    @EnvironmentObject var store: WordStore
        @EnvironmentObject var router: Router
    
    @Environment(\.dismiss) var dismiss
    @State private var selectedLesson: Lesson? = nil
    @State private var lessons: [Lesson] = loadLessons()

    var body: some View {

            ZStack(alignment: .top) {
                Color("AlphabetMenuWaterColor")
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 0) {
                        // Шапка
                        ZStack {
                            Color("AlphabetMenuWaterColor")
                            HStack {
                                Button(action: { dismiss() }) {
                                    Image("Back")
                                        .resizable()
                                        .frame(width: 13, height: 20)
                                        .padding(.leading, 18)
                                }
                                Spacer()
                                Text("Αλφάβητο")
                                    .font(.custom("GentiumBookPlus", size: 30))
                                    .foregroundColor(Color("SearchWordMenuGreekText"))
                                Spacer()
                                Rectangle()
                                    .frame(width: 13, height: 20)
                                    .opacity(0)
                                    .padding(.trailing, 18)
                            }
                            .frame(height: 60)
                        }

                        // Карта + иконки
                        GeometryReader { geo in
                            let mapWidth = geo.size.width
                            let aspectRatio: CGFloat = 9.0  // карта 9:1
                            let mapHeight = mapWidth * aspectRatio

//                            VStack(spacing: 0) {
                                ZStack(alignment: .topLeading) {
                                    Image("IslandAlphabet")
                                        .resizable()
                                        .aspectRatio(1 / aspectRatio, contentMode: .fit)
                                        .frame(width: mapWidth)
                                    
                                    Image("BackgroundTree_v2")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 100)
                                            .position(x: mapWidth * 0.17, y: mapHeight * 0.025)
                                    
                                    Image("Road_A_to_B")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 170)
                                            .position(x: mapWidth * 0.61, y: mapHeight * 0.059)
                                    
                                    Image("Road_B_to_G")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 170)
                                            .position(x: mapWidth * 0.48, y: mapHeight * 0.117)
                                    
                                    Image("River_p1")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 198)
                                            .position(x: mapWidth * 0.76, y: mapHeight * 0.119)
                                    
                                    Image("River_p2")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 210)
                                            .position(x: mapWidth * 0.236, y: mapHeight * 0.192)
                                    
                                    Image("Road_G_to_D")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 110)
                                            .position(x: mapWidth * 0.7, y: mapHeight * 0.155)
                                    
                                    Image("Road_D_to_E")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 120)
                                            .position(x: mapWidth * 0.58, y: mapHeight * 0.203)
                                    
                                    Image("OlivesShadow")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 110)
                                            .position(x: mapWidth * 0.31, y: mapHeight * 0.23)
                                    
                                    ForEach(iconItems) { item in
                                        IconView(item: item) { letter in
                                                                                if let found = lessons.first(where: {
                                                                                    $0.letter.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
                                                                                    ==
                                                                                    letter.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
                                                                                }) {
                                                                                    router.push(.lesson(found))
                                                                                } else {
                                                                                    print("❌ Урок не найден для буквы: \(letter)")
                                                                                }
                                                                            }
                                            
                                        .position(
                                            x: mapWidth * item.x,
                                            y: mapHeight * item.y
                                        )
                                        .zIndex(1)
                                    }
                                }
                                .frame(height: mapHeight)
//                                Spacer(minLength: 100)
//                            }
                        }
                        .frame(height: 3700) // Или адаптивно через aspectRatio
                    }
                }

                // Навигация
//                .navigationDestination(item: $selectedLesson) { lesson in
//                                    LessonView(lesson: lesson)
//                                }
                .navigationBarHidden(true)
                    .navigationBarBackButtonHidden(true)
            }
        }
    }


#Preview {
    AlphabetMenuView()
        .environmentObject(Router())
        .environmentObject(WordStore())
}
