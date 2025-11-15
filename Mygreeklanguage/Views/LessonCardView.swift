//
//  LessonCardView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 23.07.2025.
//

import SwiftUI

struct LessonCardView: View {
    let card: LessonCard

    var body: some View {
        switch card.type {
        case "intro":
            AlphabetFirstCardView(
                letter: card.sign ?? "",
                greekText: card.greek ?? "",
                russianText: card.russian ?? "",
                greekLetterSound: card.sound ?? ""
            )
        case "sound":
            AlphabetSecondCardView(
                letter: card.sign ?? "",
                greekText: card.greek ?? "",
                russianText: card.russian ?? "",
                greekLetterSound: card.sound ?? "",
                translation: card.translation ?? ""
            )
        case "bravo":
            AlphabetBravoView(
                letter: card.sign ?? "",
                greekText: card.greek ?? "",
                russianText: card.russian ?? ""
            )
        case "word":
            AlphabetWordCardView(
                card: card
            )
        case "diphthong":
            AlphabetDiphthongCardView(
                letter: card.sign ?? "",
                readsAsText: card.readsAs ?? "",
                greekText: card.greek ?? "",
                russianText: card.russian ?? "",
                greekLetterSound: card.sound ?? "",
                translation: card.translation ?? ""
            )
            
        default:
            EmptyView()
        }
    }
}


//struct LessonCardView: View {
//    let card: LessonCard
//
//    var body: some View {
//        VStack(spacing: 20) {
//            Text("🧩 Тип: \(card.type)")
//            Text("🇬🇷 \(card.greek ?? "—")")
//            Text("🇷🇺 \(card.russian ?? "—")")
//        }
//    }
//}
