//
//  SpeechRecorderViewModel.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 29.10.2025.
//

// SpeechRecorderViewModel.swift
import Foundation
import SwiftUI


extension SpeechRecorderViewModel {
    enum Feedback: Equatable {
        case idle
        case recording
        case success(String)         // распознанный текст
        case failure(String)         // распознанный текст (ошибка)
    }
}

final class SpeechRecorderViewModel: ObservableObject {
    @Published var isRecording = false
    @Published var recognizedText = ""
    @Published var isMatched = false
    
    @Published var feedback: Feedback = .idle

    private let service: SpeechService
    private var expected: String?
//    private var cancellables = Set<AnyCancellable>()

    init(service: SpeechService = AppleSpeechService()) {
        self.service = service
    }

    func setExpected(_ text: String?) { expected = text }

    func toggle() {
        isRecording ? stop() : start()
    }

    func start() {
        guard !service.isRecording else { return }
        recognizedText = ""
        isMatched = false
        feedback = .recording
        isRecording = true
        
        service.start(expected: expected) { [weak self] result in
            guard let self = self else { return }
            DispatchQueue.main.async {
                self.recognizedText = result.text
                //                self.isMatched = self.compare(self.recognizedText, with: self.expected)
                //                self.isRecording = self.service.isRecording
                let match = self.compare(result.text, with: self.expected)
                self.isMatched = match
                // Отдаём фидбек только когда получен финал ИЛИ запись остановлена,
                // чтобы не мигать ошибкой на промежуточных гипотезах
                if result.isFinal || !self.service.isRecording {
                    self.feedback = match ? .success(result.text) : .failure(result.text)
                    if !match { self.scheduleAutoHideFailure() }
                }
                self.isRecording = self.service.isRecording
            }
            //        isRecording = true
        }
    }

    func stop() {
        service.stop()
        isRecording = false
        // если распознавание остановили вручную, но уже есть текст — зафиксируем состояние
        if !recognizedText.isEmpty && feedback == .recording {
            let match = compare(recognizedText, with: expected)
            feedback = match ? .success(recognizedText) : .failure(recognizedText)
            if !match { scheduleAutoHideFailure() }
        } else if recognizedText.isEmpty {
            feedback = .idle
        }
    }
    
    private func scheduleAutoHideFailure() {
        // Автоматически скрыть «Попробуй ещё раз» через 1.6 сек,
        // если пользователь не начал новую запись
        let current = feedback
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.6) { [weak self] in
            guard let self = self else { return }
            if self.feedback == current && !self.isRecording {
                self.feedback = .idle
            }
        }
    }

    // простое сравнение; при желании — нормализовать accents/диакритики/пробелы
    private func compare(_ a: String, with b: String?) -> Bool {
        guard let b = b, !b.isEmpty else { return false }
//        return a.trimmingCharacters(in: .whitespacesAndNewlines)
//            .folding(options: .diacriticInsensitive, locale: .current)
//            .caseInsensitiveCompare(
//                b.trimmingCharacters(in: .whitespacesAndNewlines)
//                 .folding(options: .diacriticInsensitive, locale: .current)
//            ) == .orderedSame
        let normA = a.trimmingCharacters(in: .whitespacesAndNewlines)
            .folding(options: .diacriticInsensitive, locale: Locale(identifier: "el_GR"))
            .lowercased()
        let normB = b.trimmingCharacters(in: .whitespacesAndNewlines)
            .folding(options: .diacriticInsensitive, locale: Locale(identifier: "el_GR"))
            .lowercased()
        return normA == normB
    }
}
