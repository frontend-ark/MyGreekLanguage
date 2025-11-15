
import SwiftUI

struct SearchView: View {
    @EnvironmentObject var store: WordStore
    @EnvironmentObject var router: Router
    
    @State private var query = ""
    @FocusState private var isFocused: Bool
    
    private var filteredWords: [Word] {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !q.isEmpty else { return store.words }
        return store.words.filter {
            $0.greek.localizedCaseInsensitiveContains(q) ||
            $0.translation.localizedCaseInsensitiveContains(q)
        }
    }
    
    private var showEmptyKraken: Bool {
        filteredWords.isEmpty && !query.isEmpty
    }
    
    let searchWavesBack: [WaveLayer] = [
        WaveLayer(color: Color(red: 2/255, green: 77/255, blue: 134/255), duration: 6, offsetY: -5,  opacity: 0.7),
        WaveLayer(color: Color(red: 205/255, green: 216/255,  blue: 221/255), duration: 9, offsetY: -15, opacity: 0.95)
    ]
    
    let searchWaves: [WaveLayer] = [
        WaveLayer(color: Color(red: 2/255, green: 77/255, blue: 134/255), duration: 7, offsetY: -5,  opacity: 0.7),
        WaveLayer(color: Color(red: 2/255, green: 77/255,  blue: 134/255), duration: 8, offsetY: -25, opacity: 0.9),
        WaveLayer(color: Color(red: 205/255, green: 216/255,  blue: 221/255), duration: 9, offsetY: -50, opacity: 0.7)
    ]
    
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .bottom) {
                Color("MenuIslandColor")
                    .ignoresSafeArea()
                
                VStack(spacing: 12) {
                    searchField
                    mainContent(geo: geo)
                    Spacer(minLength: isFocused ? 200 : 120)
                }
                .padding(.bottom, geo.safeAreaInsets.bottom)
                
                backgroundWaves
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { toolbarContent }
            .navigationBarBackButtonHidden(true)
        }
    }
}

//
// MARK: - Components
//

private extension SearchView {
    
    var searchField: some View {
        ZStack(alignment: .leading) {
            TextField("", text: $query)
                .focused($isFocused)
                .padding(.leading, 8)
                .padding(10)
                .background(Color("SearchWordTextFieldColor"))
                .cornerRadius(10)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color("SearchWordForm"), lineWidth: 0.3)
                )
                .shadow(color: Color.black.opacity(0.01), radius: 4, x: 0, y: 2)
                .font(.custom("UbuntuCondensed-Regular", size: 18))
                .foregroundColor(Color("SearchWordEnter"))
            
            if query.isEmpty {
                Text("Введи слово…")
                    .foregroundColor(Color("SearchWordText"))
                    .font(.custom("UbuntuCondensed-Regular", size: 18))
                    .padding(.leading, 18)
                    .opacity(0.4)
            }
        }
        .padding(.horizontal)
        .padding(.top, 12)
    }
    
    @ViewBuilder
    func mainContent(geo: GeometryProxy) -> some View {
        if showEmptyKraken {
            VStack(spacing: 12) {
                Text("Δεν έχω αυτή τη λέξη")
                    .font(.custom("GentiumBookPlus-Bold", size: 20))
                    .foregroundColor(Color("MenuTextBlue"))
                
                Text("У меня нет такого слова")
                    .font(.custom("UbuntuCondensed-Regular", size: 16))
                    .foregroundColor(Color("MenuButtonFill"))
            }
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .position(x: geo.size.width / 2, y: geo.size.height / 2.8)
            .zIndex(1)
        } else {
            ScrollView {
                LazyVStack(spacing: 10) {
                    ForEach(filteredWords) { word in
                        Button {
                            router.push(.wordCard(word.id))
                        } label: {
                            wordRow(word)
                        }
                        .padding(.horizontal, 18)
                    }
                }
                .padding(.top, 4)
            }
            .scrollDismissesKeyboard(.interactively)
        }
    }
    
    func wordRow(_ word: Word) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(word.greek)
                    .font(.custom("GentiumBookPlus-Bold", size: 20))
                    .foregroundColor(Color("MenuTextBlue"))
                Text(word.translation)
                    .font(.custom("UbuntuCondensed-Regular", size: 18))
                    .foregroundColor(Color("MenuButtonFill"))
            }
            Spacer()
            Button(action: { store.toggleFavorite(for: word) }) {
                Image(word.isFavorite ? "Star" : "NotChosenWord")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .padding(6)
            }
            .contentShape(Rectangle())
        }
        .padding()
        .background(Color("SearchWordTextFieldColor"))
        .cornerRadius(16)
        .shadow(color: Color("SearchWordForm").opacity(0.4), radius: 2, x: 2, y: 2)
    }
    
    var backgroundWaves: some View {
        ZStack(alignment: .bottom) {
            WaveView(layers: searchWavesBack)
                .frame(height: 180)
                .offset(y: 40)
                .ignoresSafeArea(edges: .bottom)
            
            if showEmptyKraken {
                Image("SearchWordKrakenSad")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .padding(.bottom, 90)
            }
            
            WaveView(layers: searchWaves)
                .frame(height: 180)
                .offset(y: 40)
                .ignoresSafeArea(edges: .bottom)
        }
    }
    
    @ToolbarContentBuilder
    var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .principal) {
            Text("Έρευνα")
                .font(.custom("GentiumBookPlus", size: 28))
                .foregroundColor(Color("GreekWaterBlue"))
        }
        ToolbarItem(placement: .navigationBarLeading) {
            Button { router.pop() } label: {
                Image("Back")
                    .resizable()
                    .frame(width: 13, height: 20)
                    .padding(.leading, 18)
            }
        }
        ToolbarItem(placement: .navigationBarTrailing) {
            Button { router.push(.addWord) } label: {
                Image("AddWord")
                    .resizable()
                    .frame(width: 23, height: 26)
                    .padding(.trailing, 18)
            }
        }
    }
}

//
// MARK: - Preview
//

#Preview {
    NavigationStack {
        SearchView()
            .environmentObject(WordStore.preview)
            .environmentObject(Router())
    }

}
