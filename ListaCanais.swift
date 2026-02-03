//
//  ListaCanais.swift
//  ModoAudio
//
//  Created by LUIZ PASSARONI on 03/02/26.
//

import SwiftUI

struct ListaCanais: View {
    
    @State private var showPlayer: Bool = false
    
    var body: some View {
        ZStack {
            Layout.backgroundColor
                .ignoresSafeArea()
            
            VStack(spacing: 100) {
                Text("Radios")
                    .foregroundColor(Color(.white))
                
                VStack {
                    // Cell 1
                    channelCell(name: "CBN RIO",
                                description: "description channel",
                                imageURL: "https://play-lh.googleusercontent.com/qVF0WTNGWynai2Dm8v7cAEXGWjz_kCiSFVGwbYhziFNYGAnNdAQ8sja9JLbgArF-fg=w480-h960-rw")
                    .onTapGesture {
                        self.showPlayer.toggle()
                        print("cliquei aqui!")
                    }
                    
                    // Cell 2
                    channelCell(name: "RADIO GLOBO",
                                description: "description channel",
                                imageURL: "https://play-lh.googleusercontent.com/qVF0WTNGWynai2Dm8v7cAEXGWjz_kCiSFVGwbYhziFNYGAnNdAQ8sja9JLbgArF-fg=w480-h960-rw")
                    
                }
                .foregroundColor(Color(.white))
                
                
                Spacer()
                
            }
        }
        .sheet(isPresented: self.$showPlayer) {
            ContentView()
        }
    }
    
    func channelCell(name: String, description: String, imageURL: String) -> some View {
        HStack {
            AsyncImage(url: URL(string: imageURL)){ result in
                result.image?
                    .resizable()
                    .scaledToFill()
            }
            .frame(width: 100, height: 100)
                .padding()
            VStack(alignment: .leading) {
                Text(name)
                Text(description)
            }
        }
    }
    
    }
 



