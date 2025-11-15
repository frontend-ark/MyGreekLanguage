//
//  ContentView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 14.05.2025.
//

import SwiftUI

struct WordListView: View {
    @EnvironmentObject var store: WordStore

    var body: some View {
        List(store.words) { word in
            VStack(alignment: .leading) {
                Text(word.greek).font(.headline)
                Text(word.translation).font(.subheadline).foregroundColor(.gray)
            }
        }
        .navigationTitle("Словарь")
    }
}

#Preview {
    WordListView()
        .environmentObject(WordStore.preview)
}
