//
//  ComingSoonView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 10.11.2025.
//

import SwiftUI

struct ComingSoonView: View {
    let title: String
    let subtitle: String
    let systemImage: String

    init(title: String,
         subtitle: String = "В разработке",
         systemImage: String = "hammer") {
        self.title = title
        self.subtitle = subtitle
        self.systemImage = systemImage
    }

    var body: some View {
        ZStack {
            Color("MenuIslandColor").ignoresSafeArea()

            VStack(spacing: 16) {
                Image(systemName: systemImage)
                    .font(.system(size: 52, weight: .regular))
                    .foregroundColor(Color("MenuTextBlue"))
                Text(title)
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundColor(Color("MenuTextBlue"))
                Text(subtitle)
                    .font(.system(size: 17))
                    .foregroundColor(.secondary)

                // ↓ Место для будущих CTA
                // Button("Открыть дизайн в Figma") { ... }
            }
            .padding(24)
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text(title)
                    .font(.custom("GentiumBookPlus", size: 24))
                    .foregroundColor(Color("GreekWaterBlue"))
            }
        }
    }
}

#Preview {
    NavigationStack {
        ComingSoonView(title: "Αριθμοί")
    }
}

