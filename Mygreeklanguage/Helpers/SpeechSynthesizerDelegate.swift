//
//  SpeechSynthesizerDelegate.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 27.06.2025.
//

import AVFoundation

class SpeechSynthesizerDelegate: NSObject, AVSpeechSynthesizerDelegate {
    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        print("✅ Озвучивание завершено: \(utterance.speechString)")
    }

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
        print("⚠️ Озвучивание отменено: \(utterance.speechString)")
    }

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didStart utterance: AVSpeechUtterance) {
        print("▶️ Озвучивание началось: \(utterance.speechString)")
    }

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinishSpeaking finished: Bool) {
        print("🔁 Завершилось с флагом: \(finished)")
    }

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didPause utterance: AVSpeechUtterance) {
        print("⏸️ Озвучивание поставлено на паузу.")
    }

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didContinue utterance: AVSpeechUtterance) {
        print("▶️ Озвучивание возобновлено.")
    }

    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFailToContinue utterance: AVSpeechUtterance, withError error: Error) {
        print("❌ Ошибка продолжения: \(error.localizedDescription)")
    }
}
