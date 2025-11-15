//
//  MenuItem.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 28.05.2025.
//
import SwiftUI

struct MenuItem: Identifiable {
    let id = UUID()
    let imageName: String
    let label: String
    let position: CGPoint
}
