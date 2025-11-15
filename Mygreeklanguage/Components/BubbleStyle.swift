//
//  BubbleStyle.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 27.09.2025.
//

//  BubbleStyle.swift
//  Mygreeklanguage

import SwiftUI

enum BubbleStyle {
    case greek
    case russian
    case neutral
    
    var fontName: String {
        switch self {
        case .greek:
            return "GentiumBookPlus"
        case .russian:
            return "UbuntuCondensed-Regular"
        case .neutral:
            return "System"
        }
    }
    
    var fontSize: CGFloat {
        switch self {
        case .greek: return 20
        case .russian: return 20
        case .neutral: return 16
        }
    }
    
    var fontColor: Color {
        switch self {
        case .greek: return Color("SearchWordMenuGreekText")
        case .russian: return Color("SearchWordMenuGreekText")
        case .neutral: return Color("SearchWordMenuGreekText")
        }
    }
    
    var lineSpacing: CGFloat {
        switch self {
        case .greek:
            return 3
        case .russian:
            return 10  
        case .neutral:
            return 4
        }
    }
    
    var extraTrailingPadding: CGFloat {
           switch self {
           case .greek:
               return 35
           case .russian:
               return 35
           case .neutral:
               return 35
           }
       }
}
