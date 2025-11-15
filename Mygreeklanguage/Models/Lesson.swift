//
//  Lesson.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 22.07.2025.
//

import Foundation

struct LessonData: Codable {
    let lessons: [Lesson]
}

struct Lesson: Codable, Identifiable, Hashable {
    var id: String { letter } // для использования в ForEach
    let letter: String
    let title: String
    let cards: [LessonCard]
}

struct LessonCard: Codable, Identifiable, Hashable {
    var id = UUID() // для SwiftUI списков 
    let type: String
    let sign: String?
    // Данные, которые зависят от типа карточки
    let greek: String?
    let russian: String?
    let image: String?
    let sound: String?
    let phrase: String?
    let translation: String?
    let transcription: String?
    let wordId: UUID?
    let readsAs: String?
    
    enum CodingKeys: String, CodingKey {
            case sign, type, greek, russian, image, sound, phrase, translation, transcription, readsAs
            // ⛔️ Без 'id'!
            case wordId
        }
}
