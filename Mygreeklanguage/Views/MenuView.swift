

import SwiftUI

enum MenuScreen: Hashable {
    case numbers
    case alphabet
    case phrases
    case culture
    case tests
    case grammar
}

struct MenuView: View {
    @State private var selectedMenu: MenuScreen?
    @EnvironmentObject var store: WordStore
    @EnvironmentObject var router: Router

    var body: some View {
        
            ZStack {
                Color("MenuWaterColor")
                    .ignoresSafeArea()
                    .zIndex(-1)

                Image("IslandWelcome")
                    .resizable()
                    .interpolation(.high)
                    .scaledToFit()
                    .offset(x: 0, y: -345)

                Image("Star")
                    .resizable()
                    .interpolation(.high)
                    .frame(width: 30, height: 28)
                    .offset(x: -170, y: -370)

                Button{
                    router.push(.search)
                } label: {
                    Image("MagGlass")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .offset(x: -18, y: 8)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                .zIndex(3)

                Text("Καλωσόρισμα")
                    .font(.custom("GentiumBookPlus-Bold", size: 40))
                    .foregroundColor(Color("MenuTextBlue"))
                    .fontWeight(.regular)
                    .padding(.top, -355)

//                AnimatedMenuWaveView()
//                    .frame(height: 140)
//                    .offset(y: 30)
//                    .zIndex(0)

                Image("IslandBig")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 355)
                    .offset(x: 0, y: 30)

                Image("IslandLittle")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150)
                    .offset(x: -80, y: 270)

                // Кнопки на большом острове
                MenuButton(icon: "IconNumbers", label: "Цифры",
                           offset: CGPoint(x: -110, y: -100),
                           iconSize: CGSize(width: 37, height: 42),
                           iconOffset: CGSize(width: 0, height: 0.4)) {
                    router.push(.numbers)
                }

                MenuButton(icon: "IconGramma", label: "Грамматика",
                           offset: CGPoint(x: 10, y: -110),
                           iconSize: CGSize(width: 42, height: 44),
                           iconOffset: CGSize(width: 1, height: 3)) {
                    router.push(.grammar)
                }

                MenuButton(icon: "IconAlphabet", label: "Алфавит",
                           offset: CGPoint(x: 110, y: -40),
                           iconSize: CGSize(width: 39, height: 39),
                           iconOffset: CGSize(width: 0.8, height: 0)) {
                    router.push(.alphabetMenu)
                }

                MenuButton(icon: "IconPhrase", label: "Фразы",
                           offset: CGPoint(x: -80, y: 32),
                           iconSize: CGSize(width: 36, height: 45),
                           iconOffset: CGSize(width: 0, height: 0)) {
                    router.push(.phrases)
                }

                MenuButton(icon: "IconCulture", label: "Культура",
                           offset: CGPoint(x: 50, y: 145),
                           iconSize: CGSize(width: 40, height: 45),
                           iconOffset: CGSize(width: 1, height: -0.5)) {
                    router.push(.culture)
                }

                Image("Star")
                    .resizable()
                    .interpolation(.high)
                    .frame(width: 20, height: 20)
                    .offset(x: 140, y: 170)

                MenuButton(icon: "IconTests", label: "Тесты",
                           offset: CGPoint(x: -101, y: 262),
                           iconSize: CGSize(width: 54, height: 54),
                           iconOffset: CGSize(width: 0, height: 0)) {
                    router.push(.tests)
                }

                VStack(spacing: 4) {
                    Image("MenuKrakenNice")
                        .resizable()
                        .frame(width: 103.32, height: 80)
                    Text("Слова")
                        .font(.custom("UbuntuCondensed-Regular", size: 16))
                        .foregroundColor(Color("MenuTextBlue"))
                }
                .offset(x: 120, y: 345)
                .navigationBarBackButtonHidden(true)
            }
//            .navigationDestination(item: $selectedMenu) { screen in
//                switch screen {
//                case .numbers:
//                    Test()
//                case .alphabet:
//                    AlphabetMenuView()
//                case .phrases:
//                    Text("Фразы (заглушка)")
//                case .culture:
//                    Text("Культура (заглушка)")
//                case .tests:
//                    Text("Тесты (заглушка)")
//                case .grammar:
//                    Text("Грамматика (заглушка)")
//                }
//            }
        
    }
}

#Preview {
    MenuView()
           .environmentObject(WordStore())
           .environmentObject(Router())
}
