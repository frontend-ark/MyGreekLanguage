//
//  UINavigationBarAppearance+Colored.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 17.06.2025.
//

import Foundation
import UIKit

extension UINavigationBarAppearance {
    static func colored(_ color: UIColor) -> UINavigationBarAppearance {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = color
        return appearance
    }
}

