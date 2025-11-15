//
//  AppRootView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 10.11.2025.
//

import SwiftUI

struct AppRootView: View {
    @StateObject private var router = Router()
    @StateObject private var store  = WordStore()

    var body: some View {
        NavigationStack(path: $router.path) {
            SplashView() // стартовый экран
                .navigationDestination(for: AppRoute.self) { route in
                    destination(for: route)
                }
        }
        .environmentObject(router)
        .environmentObject(store)
    }

    @ViewBuilder
    private func destination(for route: AppRoute) -> some View {
        switch route {
        case .menu:
            MenuView()

        // Работа со словами
        case .search:
            SearchView().navigationBarTitleDisplayMode(.inline)
        case .addWord:
            AddWordView()
        case .wordList:
            WordListView()
        case let .wordCard(id):
            if let word = store.words.first(where: { $0.id == id }) {
                   WordCardView(word: word)
               } else {
                   // fallback, если слова нет в сторе (удалено/не загружено)
                   ComingSoonView(title: "Слово не найдено", systemImage: "exclamationmark.triangle")
               }

        // Учебные разделы
        case .numbers:
//            NumbersView()
            ComingSoonView(title: route.navTitle, systemImage: route.systemImage)
        case .alphabetMenu:
            AlphabetMenuView()
        case let .lesson(lesson):
            LessonView(lesson: lesson)
        case .phrases:
//            PhrasesView()
            ComingSoonView(title: route.navTitle, systemImage: route.systemImage)
        case .culture:
//            CultureView()
            ComingSoonView(title: route.navTitle, systemImage: route.systemImage)
        case .tests:
//            TestsView()
            ComingSoonView(title: route.navTitle, systemImage: route.systemImage)
        case .grammar:
//            GrammarView()
            ComingSoonView(title: route.navTitle, systemImage: route.systemImage)
        case .quiz:
            QuizView()
        }
        
    }
}

#Preview {
    AppRootView()
}
