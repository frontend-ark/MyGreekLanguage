import SwiftUI
import AVFoundation

struct RepeatAfterMeLessonView: View {
    @StateObject private var vm = SpeechRecorderViewModel()

    @State private var currentPhrase = "Καλημέρα"
    private let synthesizer = AVSpeechSynthesizer()

    var body: some View {
        VStack(spacing: 30) {
            Text("Слушай и повторяй")
                .font(.title2)

            Text("👉 \(currentPhrase)")
                .font(.largeTitle)
                .padding()

            Button("▶️ Слушать фразу") {
                speak(text: currentPhrase)
            }

            Button(action: {
                vm.toggle()
                }) {
                    Text(vm.isRecording ? "⏹ Остановить запись" : "🎙 Начать запись")
                        .foregroundColor(.white)
                        .padding()
                        .background(vm.isRecording ? .red : .green)
                        .clipShape(Capsule())
            }

            if !vm.recognizedText.isEmpty {
                Text("Вы сказали: \(vm.recognizedText)")
                    .padding()
            }

            if vm.isMatched {
                Text("✅ Молодец! Всё правильно.")
                    .foregroundColor(.green)
                Button("➡️ Следующее задание") {
                              nextPhrase()
                }
            }
        }
        .padding()

    // Подскажем VM целевую фразу при входе
    .onAppear { vm.setExpected(currentPhrase) }
    // Если фраза изменилась — обновим эталон и очистим предыдущий результат
    .onChange(of: currentPhrase) { oldValue, newValue in
        vm.setExpected(newValue)
        vm.recognizedText = ""
        vm.isMatched = false
    }
    // Страховка: при уходе со страницы остановим запись
    .onDisappear {
        if vm.isRecording { vm.stop() }
    }
}

private func speak(text: String) {
    // если шла запись — временно остановим, чтобы не ловить собственный звук
    if vm.isRecording { vm.stop() }

    let utterance = AVSpeechUtterance(string: text)
    utterance.voice = AVSpeechSynthesisVoice(language: "el-GR")
    utterance.rate = 0.5

    do {
        try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.duckOthers])
        try AVAudioSession.sharedInstance().setActive(true, options: .notifyOthersOnDeactivation)
    } catch {
        print("⚠️ AVAudioSession playback error: \(error)")
    }

    synthesizer.speak(utterance)
}

private func nextPhrase() {
    currentPhrase = "Ευχαριστώ"
    // Остальное очистится .onChange(of: currentPhrase)
    }
}

#Preview {
    RepeatAfterMeLessonView()
}

