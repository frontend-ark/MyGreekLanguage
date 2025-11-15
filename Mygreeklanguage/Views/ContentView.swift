//
//  ContentView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 14.05.2025.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: WordStore
    @EnvironmentObject var router: Router
    
    var body: some View {
       
            VStack(spacing: 20) {
                NavigationLink("📖 Просмотр слов") {
                    WordListView()
                }
                .buttonStyle(.borderedProminent)

                NavigationLink("🎮 Карточки (угадай перевод)") {
                    QuizView()
                }
                .buttonStyle(.borderedProminent)
                
                NavigationLink("➕ Добавить слово") {
                    AddWordView()
                                }
                                .buttonStyle(.borderedProminent)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .ignoresSafeArea()
            .navigationTitle("Меню")
            .padding()
        
    }
}

#Preview {
    NavigationStack {
           ContentView()
               .environmentObject(WordStore.preview)
               .environmentObject(Router())
       }
}
