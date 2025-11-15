
import Foundation
import SwiftUI

final class WordStore: ObservableObject {
    @Published private(set) var words: [Word] = []
    
    // MARK: - Хранилище
    private let userWordsKey = "userWords.v1"
    private let favoritesKey = "baseWordFavorites.v1" // UUID строками
    
    // MARK: - Локальные массивы
    
    private var baseWords: [Word] = [] // из words.json
    private var userWords: [Word] = [] // добавленные пользователем
    private var baseFavorites: Set<UUID> = [] // избранность базовых слов

    init() {
        loadAll()
    }

    // MARK: - Публичные методы
    
    func addWord(_ word: Word) {
        var w = word
        w.isUserWord = true
        userWords.append(w)
        saveUserWords()
        recomputeWords()
        
    }
    
    func updateWord(_ updated: Word) {
        if updated.isUserWord {
                   // редактируем пользовательское слово
                   if let idx = userWords.firstIndex(where: { $0.id == updated.id }) {
                       userWords[idx] = updated
                       saveUserWords()
                   }
               } else {
                   // базовое — нельзя изменять напрямую, создаём "оверлей"
                   var copy = updated
                   copy.isUserWord = true
                   if let idx = userWords.firstIndex(where: { $0.id == updated.id }) {
                       userWords[idx] = copy
                   } else {
                       userWords.append(copy)
                   }
                   saveUserWords()
               }
               recomputeWords()
           }
    
    func removeWord(_ word: Word) {
           guard word.isUserWord else {
               // базовые слова не удаляем
               return
           }
           if let idx = userWords.firstIndex(where: { $0.id == word.id }) {
               userWords.remove(at: idx)
               saveUserWords()
               recomputeWords()
           }
       }

    func toggleFavorite(for word: Word) {
            if word.isUserWord {
                if let idx = userWords.firstIndex(where: { $0.id == word.id }) {
                    userWords[idx].isFavorite.toggle()
                    saveUserWords()
                }
            } else {
                // базовые — избранность в отдельном Set
                if baseFavorites.contains(word.id) {
                    baseFavorites.remove(word.id)
                } else {
                    baseFavorites.insert(word.id)
                }
                saveBaseFavorites()
            }
            recomputeWords()
        }
    
    // 🆕 Утилита: достать слово по UUID
    func word(with id: UUID) -> Word? { // 🆕
            words.first { $0.id == id }     // 🆕
        }

    // MARK: - Загрузка / сохранение

    private func loadAll() {
            loadBaseWordsFromBundle()
            loadUserWords()
            loadBaseFavorites()
            recomputeWords()
        }

        private func recomputeWords() {
            // 1. Базовые + проставляем избранность
            var mappedBase = baseWords.map { base -> Word in
                var w = base
                w.isFavorite = baseFavorites.contains(base.id)
                return w
            }

            // 2. Накладываем "оверлеи" из userWords (по id)
            let userById = Dictionary(uniqueKeysWithValues: userWords.map { ($0.id, $0) })
            for i in mappedBase.indices {
                if let override = userById[mappedBase[i].id] {
                    mappedBase[i] = override
                }
            }

            // 3. Добавляем только новые пользовательские (без id в базе)
            let baseIds = Set(mappedBase.map { $0.id })
            let onlyNewUser = userWords.filter { !baseIds.contains($0.id) }

            // 4. Объединяем
            let combined = mappedBase + onlyNewUser

            // 5. Сортировка по греческому слову (можно поменять)
            words = combined.sorted { $0.greek.localizedCaseInsensitiveCompare($1.greek) == .orderedAscending }
        }

        private func loadBaseWordsFromBundle() {
            guard let url = Bundle.main.url(forResource: "words", withExtension: "json"),
                  let data = try? Data(contentsOf: url) else {
                print("⚠️ Не найден words.json")
                baseWords = []
                return
            }
            do {
                var decoded = try JSONDecoder().decode([Word].self, from: data)
                for i in decoded.indices {
                    decoded[i].isUserWord = false
                }
                baseWords = decoded
            } catch {
                print("⚠️ Ошибка декодирования words.json: \(error)")
                baseWords = []
            }
        }

        private func loadUserWords() {
            guard let data = UserDefaults.standard.data(forKey: userWordsKey) else {
                userWords = []
                return
            }
            do {
                var decoded = try JSONDecoder().decode([Word].self, from: data)
                for i in decoded.indices {
                    decoded[i].isUserWord = true
                }
                userWords = decoded
            } catch {
                print("⚠️ Ошибка загрузки пользовательских слов: \(error)")
                userWords = []
            }
        }

        private func saveUserWords() {
            do {
                let data = try JSONEncoder().encode(userWords)
                UserDefaults.standard.set(data, forKey: userWordsKey)
            } catch {
                print("⚠️ Ошибка сохранения пользовательских слов: \(error)")
            }
        }

        private func loadBaseFavorites() {
            if let raw = UserDefaults.standard.array(forKey: favoritesKey) as? [String] {
                baseFavorites = Set(raw.compactMap(UUID.init))
            } else {
                baseFavorites = []
            }
        }

        private func saveBaseFavorites() {
            let raw = baseFavorites.map { $0.uuidString }
            UserDefaults.standard.set(raw, forKey: favoritesKey)
        }
    }

//#if DEBUG
//extension WordStore {
//    /// Превью-версия стора для SwiftUI Preview
//    static var preview: WordStore {
//        let s = WordStore()
//        // добавляем пару тестовых слов
//        s.addWord(
//            Word(
//                greek: "Καλημέρα",
//                translation: "Доброе утро",
//                transcription: "kalimera",
//                definitionRus: "Приветствие утром",
//                definitionGr: "Χαιρετισμός το πρωί",
//                examples: ["Καλημέρα, πώς είσαι;"],
//                isFavorite: false,
//                isUserWord: true
//            )
//        )
//        s.addWord(
//            Word(
//                greek: "Ευχαριστώ",
//                translation: "Спасибо",
//                transcription: "efcharistó",
//                definitionRus: "Выражение благодарности",
//                definitionGr: "Έκφραση ευγνωμοσύνης",
//                examples: ["Ευχαριστώ πολύ!"],
//                isFavorite: true,
//                isUserWord: true
//            )
//        )
//        
//        return s
//    }
//}
//#endif

#if DEBUG
extension WordStore {
    /// ✅ CHANGED: Превью теперь использует **реальные** слова из `words.json`,
    ///             чтобы UUID совпадали с прод-данными.
    static var preview: WordStore { // ✅ CHANGED
        WordStore()                 // ✅ CHANGED — просто создаём, он сам грузит базу
    }

    /// 🆕 Доп. фабрика для превью: можно "досыпать" слова поверх базы,
    ///    если нужно больше карточек в конкретном превью.
    static func preview(adding extra: [Word]) -> WordStore { // 🆕
        let s = WordStore()                                  // 🆕 (база уже загружена)
        extra.forEach { s.addWord($0) }                      // 🆕 (userWords-оверлеи)
        return s                                             // 🆕
    }
}
#endif
