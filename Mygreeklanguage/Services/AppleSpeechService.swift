//
//  AppleSpeechService.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 29.10.2025.
//

//  AppleSpeechService.swift
//  MyGreekLanguage
//
//  Реализация протокола SpeechService на базе SFSpeechRecognizer и AVAudioEngine.

import Foundation
import Speech
import AVFoundation

final class AppleSpeechService: SpeechService {
    private let recognizer = SFSpeechRecognizer(locale: Locale(identifier: "el-GR"))
    private let audioEngine = AVAudioEngine()
    private var request: SFSpeechAudioBufferRecognitionRequest?
    private var task: SFSpeechRecognitionTask?
    private(set) var isRecording = false

    func start(expected: String?, onUpdate: @escaping (SpeechResult) -> Void) {
        guard !isRecording else { return }

        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.record, mode: .measurement, options: .duckOthers)
            try session.setActive(true, options: .notifyOthersOnDeactivation)
        } catch {
            print("⚠️ AVAudioSession error: \(error)")
        }

        request = SFSpeechAudioBufferRecognitionRequest()
        guard let request = request else { return }

        let inputNode = audioEngine.inputNode
        request.shouldReportPartialResults = true

        task = recognizer?.recognitionTask(with: request) { result, error in
            if let result = result {
                onUpdate(SpeechResult(text: result.bestTranscription.formattedString,
                                      isFinal: result.isFinal))
            }
            if error != nil || (result?.isFinal ?? false) {
                self.stop()
            }
        }

        let format = inputNode.outputFormat(forBus: 0)
        inputNode.installTap(onBus: 0, bufferSize: 1024, format: format) {
            (buffer, _) in
            request.append(buffer)
        }

        audioEngine.prepare()
        do {
            try audioEngine.start()
            isRecording = true
        } catch {
            print("⚠️ AudioEngine start error: \(error)")
        }
    }

    func stop() {
        guard isRecording else { return }
        audioEngine.stop()
        audioEngine.inputNode.removeTap(onBus: 0)
        request?.endAudio()
        task?.cancel()
        isRecording = false
    }
}
