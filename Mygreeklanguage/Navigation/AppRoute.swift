//
//  AppRoute.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 13.09.2025.
//

import SwiftUI

enum AppRoute: Hashable {
    case menu
    
    // Работа со словами
    case search
    case addWord
    case wordList
    case wordCard(UUID) 
        
    
    // Учебные разделы
    case numbers
    case alphabetMenu
        case lesson(Lesson)
    case phrases
    case culture
    case tests
    case grammar
    case quiz
}

// MARK: - Вычисляемые свойства для удобства UI
extension AppRoute {
    /// Заголовок в навигации/тулбаре
    var navTitle: String {
        switch self {
        case .menu:          return "Меню"
        case .search:        return "Έρευνα"
        case .addWord:       return "Добавить слово"
        case .wordList:      return "Словарь"
        case .wordCard:      return "λέξη"
        case .numbers:       return "Αριθμοί"
        case .alphabetMenu:  return "Αλφάβητο"
        case .lesson(let l): return l.title
        case .phrases:       return "Φράσεις"
        case .culture:       return "Πολιτισμός"
        case .tests:         return "Тесты"
        case .grammar:       return "Γραμματική"
        case .quiz:          return "Квиз"
        }
    }
    
    
    /// Иконка SF Symbols для меню и заглушек
    var systemImage: String {
        switch self {
        case .menu:          return "square.grid.2x2"
        case .search:        return "magnifyingglass"
        case .addWord:       return "plus.circle"
        case .wordList:      return "book"
        case .wordCard:      return "character.book.closed"
        case .numbers:       return "number.square"
        case .alphabetMenu:  return "textformat.abc"
        case .lesson:        return "character.book.closed"
        case .phrases:       return "text.quote"
        case .culture:       return "theatermasks"
        case .tests:         return "checkmark.seal"
        case .grammar:       return "books.vertical"
        case .quiz:          return "questionmark.circle"
        }
    }
}
