//
//  ContentView.swift
//  Mygreeklanguage
//
//  Created by Iana Arkhipova on 14.05.2025.
//
import SwiftUI

struct SplashView: View {
    @EnvironmentObject var router: Router

    
    let splashWaves: [WaveLayer] = [
            WaveLayer(color: Color(red: 60/255, green: 125/255, blue: 163/255), duration: 6, offsetY: 0,  opacity: 0.6),
            WaveLayer(color: Color(red: 28/255, green: 81/255,  blue: 135/255), duration: 8, offsetY: -20, opacity: 0.5),
            WaveLayer(color: Color(red: 17/255, green: 70/255,  blue: 125/255), duration: 10, offsetY: -40, opacity: 0.4),
            WaveLayer(color: Color(red: 28/255, green: 81/255,  blue: 135/255), duration: 12, offsetY: -60, opacity: 0.3),
            WaveLayer(color: Color(red: 60/255, green: 125/255, blue: 163/255), duration: 14, offsetY: -80, opacity: 0.2),
            WaveLayer(color: Color(red: 17/255, green: 70/255,  blue: 125/255), duration: 16, offsetY: -100,opacity: 0.15)
        ]
    
    var body: some View {

                ZStack(alignment: .bottomTrailing) {
                    Color("GreekWaterBlue")
                        .ignoresSafeArea()
                    
                    WaveView(layers: splashWaves)
                        .offset(y: 565)
                    
                    Image("Column_final")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 180)
                        .padding(.trailing, 0)
                        .padding(.bottom, -40)
                        .zIndex(2)
                    
                    VStack(spacing: 0) {
                        Spacer().frame(height: 155)
                        
                        Text("LEARN\nGREEK")
                            .font(.custom("CinzelRoman-Bold", size: 44))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .fixedSize(horizontal: false, vertical: true)
                        
                        Spacer()
                        
                        Button {
                            withAnimation { router.push(.menu) }
                        } label: {
                            Text("Get Started")
                                .font(.custom("Spectral-Medium", size: 26))
                                .padding(.horizontal, 40)
                                .padding(.vertical, 16)
                                .background(Color("GreekSandyBeige"))
                                .foregroundColor(Color("GreekWaterBlue"))
                                .cornerRadius(30)
                                .frame(maxWidth: .infinity, alignment: .center)
                        }
                        
                        Spacer().frame(height: 60)
                    }
                    .padding(.horizontal)
                    .zIndex(2)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .ignoresSafeArea()
            }
        }



#Preview {
    SplashView()
        .environmentObject(Router())
        .environmentObject(WordStore())
}
