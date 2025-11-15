//
//  Word.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 15.05.2025.
//

import Foundation
import UIKit

struct Word: Identifiable, Codable, Equatable {
    let id: UUID
    let greek: String
    let translation: String
    let transcription: String?
    let definitionRus: String?
    let definitionGr: String?
    var examples: [String]
    var isFavorite: Bool = false
    var imageData: Data?
    var imageName: String?
    var systemImageName: String?
    var isUserWord: Bool
    
    
    // MARK: - Computed UIImage for convenience
    var image: UIImage? {
        get {
            if let data = imageData {
                return UIImage(data: data)
            }
            if let name = imageName {
                return UIImage(named: name)
            }
            if let symbol = systemImageName {
                return UIImage(systemName: symbol)   // 👈 SF Symbol как UIImage
            }
            return nil
        }
        set {
            imageData = newValue?.jpegData(compressionQuality: 0.9)
        }
    }
    
    // MARK: - Custom init for adding or updating a word
    init(id: UUID = UUID(),
         greek: String,
         translation: String,
         transcription: String? = nil,
         definitionRus: String? = nil,
         definitionGr: String? = nil,
         examples: [String] = [],
         image: UIImage? = nil,
         imageName: String? = nil,
         systemImageName: String? = nil,
         isFavorite: Bool = false,
         isUserWord: Bool = false
    ) {
        
        self.id = id
        self.greek = greek
        self.translation = translation
        self.transcription = transcription
        self.definitionRus = definitionRus
        self.definitionGr = definitionGr
        self.examples = examples
        self.isFavorite = isFavorite
        self.isUserWord = isUserWord
        
        if let image = image {
            self.imageData = image.jpegData(compressionQuality: 0.9)
        } else {
            self.imageData = nil
        }
        
        self.imageName = imageName
        self.systemImageName = systemImageName
        
    }

    enum CodingKeys: String, CodingKey {
        case id, greek, translation, transcription, definitionRus, definitionGr, examples, imageData, imageName, systemImageName, isFavorite, isUserWord
    }
    
}



