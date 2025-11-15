//
//  CustomTextField.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 11.06.2025.
//
import SwiftUI

struct CustomTextField: View {
    let placeholder: String
    @Binding var text: String
    var isMultiline: Bool = false
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color("SearchWordForm"), lineWidth: 0.5)
                .background(Color("MenuIslandColor"))
            
            if isMultiline {
                ZStack(alignment: .topLeading) {
                    if text.isEmpty {
                        Text(placeholder)
                            .foregroundColor(Color("SearchWordForm").opacity(0.4))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 14)
                            .font(.custom("UbuntuCondensed-Regular", size: 16))
                    }
                    
                    TextEditor(text: $text)
                        .padding(10)
                        .frame(height: 100)
                        .font(.custom("UbuntuCondensed-Regular", size: 16))
                        .foregroundColor(Color("SearchWordMenuGreekText"))
                        .scrollContentBackground(.hidden)
                }
            } else {
                ZStack(alignment: .leading) {
                    if text.isEmpty {
                        Text(placeholder)
                            .foregroundColor(Color("SearchWordForm").opacity(0.4))
                            .padding(.leading, 16)
                            .font(.custom("UbuntuCondensed-Regular", size: 16))
                    }
                    
                    TextField("", text: $text)
                        .padding(10)
                        .font(.custom("UbuntuCondensed-Regular", size: 16))
                        .foregroundColor(Color("SearchWordMenuGreekText"))
                }
            }
        }
        .frame(maxWidth: .infinity)
        
    }
    
}
