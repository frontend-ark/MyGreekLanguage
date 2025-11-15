//
//  ContentView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 14.05.2025.
//

import SwiftUI

struct QuizView: View {
    @EnvironmentObject var store: WordStore

    @State private var currentWord: Word?
    @State private var options: [String] = []
    @State private var feedback: String?

    var body: some View {
        VStack(spacing: 20) {
            if let word = currentWord {
                Text("Что означает:")
                    .font(.headline)
                Text(word.greek)
                    .font(.largeTitle)

                ForEach(options, id: \.self) { option in
                    Button(action: {
                        checkAnswer(option)
                    }) {
                        Text(option)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.blue.opacity(0.2))
                            .cornerRadius(8)
                    }
                }
            }

            if let feedback = feedback {
                Text(feedback)
                    .font(.title2)
                    .foregroundColor(feedback == "Правильно!" ? .green : .red)
                    .padding()
            }

            Button("Следующее слово") {
                loadNewWord()
            }
            .padding()
        }
        .padding()
        .onAppear {
            loadNewWord()
        }
        .navigationTitle("Карточки")
    }

    private func loadNewWord() {
            feedback = nil
            guard !store.words.isEmpty else {
                currentWord = nil
                options = []
                return
            }

            currentWord = store.words.randomElement()

            if let correct = currentWord {
                let wrongOptions = store.words
                    .filter { $0.translation != correct.translation }
                    .shuffled()
                    .prefix(2)
                    .map { $0.translation }

                options = (wrongOptions + [correct.translation]).shuffled()
            }
        }

    private func checkAnswer(_ answer: String) {
        if answer == currentWord?.translation {
            feedback = "Правильно!"
        } else {
            feedback = "Неправильно"
        }
    }
}

#Preview {
    NavigationStack {
        QuizView()
            .environmentObject(WordStore.preview)
            .environmentObject(Router())
    }
}
