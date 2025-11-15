//
//  SpeechService.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 29.10.2025.
//

//  Определяет протокол и базовую структуру результата распознавания речи.
//  Используется в ViewModel для взаимодействия с низкоуровневым Apple Speech API.

import Foundation

/// Структура, представляющая результат распознавания речи.
public struct SpeechResult {
    public let text: String
    public let isFinal: Bool
}

/// Протокол сервиса распознавания речи.
/// Любая конкретная реализация (например, AppleSpeechService) должна соответствовать этому интерфейсу.
public protocol SpeechService {
    var isRecording: Bool { get }

    /// Начать запись и распознавание речи.
    /// - Parameters:
    ///   - expected: Текст, с которым нужно сравнить распознанное (опционально).
    ///   - onUpdate: Колбэк, вызываемый при обновлении результата.
    func start(expected: String?, onUpdate: @escaping (SpeechResult) -> Void)

    /// Остановить запись и распознавание.
    func stop()
}

