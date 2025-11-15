//
//  LessonLoader.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 22.07.2025.
//

import Foundation

func loadLessons() -> [Lesson] {
    guard let url = Bundle.main.url(forResource: "lessons_alphabet", withExtension: "json") else {
        print("❌ lessons_alphabet.json не найден")
        return []
    }

    do {
        let data = try Data(contentsOf: url)
        let decoded = try JSONDecoder().decode(LessonData.self, from: data)
        return decoded.lessons
    } catch {
        print("❌ Ошибка загрузки JSON: \(error)")
        return []
    }
}
