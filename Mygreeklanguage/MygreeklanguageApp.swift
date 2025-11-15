//
//  MygreeklanguageApp.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 14.05.2025.
//

import SwiftUI

@main
struct MygreeklanguageApp: App {
    @StateObject private var router = Router()
    @StateObject private var store = WordStore()
    
    var body: some Scene {
        WindowGroup {
            
            AppRootView()
//            NavigationStack(path: $router.path) {
//                SplashView()
//                   
//                    .navigationDestination(for: AppRoute.self) { route in
//                        switch route {
//                        case .menu:
//                            MenuView()
////                                .environmentObject(store)
////                                .environmentObject(router)
//                            case .search:
//                                SearchView()
////                                    .environmentObject(store)
////                                    .environmentObject(router)
//                            case .addWord:
//                                AddWordView()
////                                    .environmentObject(store)
////                                    .environmentObject(router)
//                            case .wordList:
//                                WordListView()
////                                    .environmentObject(store)
////                                    .environmentObject(router)
//                            case .numbers:
//                                    Test()
//                            case .alphabetMenu:
//                                AlphabetMenuView()
////                                    .environmentObject(router)
//                                case .lesson(let lesson):
//                                    LessonView(lesson: lesson)
////                                        .environmentObject(router)
//                            case .phrases:
//                                    Text("Фразы (заглушка)")
//
//                            case .culture:
//                                    Text("Культура (заглушка)")
//
//                            case .tests:
//                                    Text("Тесты (заглушка)")
//
//                            case .grammar:
//                                    Text("Грамматика (заглушка)")
//                      
//                        case .quiz:
//                            QuizView()
//                        }
//                    }
//            }
            .environmentObject(router)
            .environmentObject(store)
        }
    }
}


