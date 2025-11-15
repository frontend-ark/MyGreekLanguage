//
//  DictionaryWordHostView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 07.11.2025.
//
import SwiftUI

struct DictionaryWordHostView: View {
    @EnvironmentObject var store: WordStore
    let wordId: UUID
    
    var body: some View {
        if let w = store.words.first(where: { $0.id == wordId }) {
            WordCardView(word: w)
        } else {
            VStack(spacing: 16) {
                Text("Слово не найдено")
                    .font(.headline)
                Text("ID: /(wordId)")
                    .font(.footnote)
                    .foregroundColor(.secondary)
            }
            .padding()
        }
    }
}
