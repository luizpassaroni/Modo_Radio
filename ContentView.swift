import SwiftUI
import AVFoundation
struct ContentView: View {
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color(red: 32/255, green: 28/255, blue: 28/255).ignoresSafeArea()
            
            VStack {
                HStack {
                    
//                    Button(action: {
//                    }) {
//                        Image(systemName: "x.circle.fill")
//
//                            .foregroundColor(.white)
//                    }
//                    Spacer()
//                    Text("Modo Audio")
//                        .foregroundColor(.white)
//                        .padding(.top)
//                    
//                    Spacer ()
//                    Button(action: {
//                    }) {
//                        Image(systemName: "airplay.audio")
////                            .font(.system(size: 50, weight: .regular))
//                            .foregroundColor(.white)
//                    }
                hearderView
                }
                .font(.system(size: 45, weight: .bold, design: .default))

                .padding(.horizontal, 16)
                
//                Rectangle()
//
                AsyncImage(url: URL(string: "https://play-lh.googleusercontent.com/qVF0WTNGWynai2Dm8v7cAEXGWjz_kCiSFVGwbYhziFNYGAnNdAQ8sja9JLbgArF-fg=w480-h960-rw")) { phase in
                    switch phase {
                    case .empty:
                        ProgressView() // Exibido enquanto a imagem está sendo carregada
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    case .failure:
//                        Image(systemName: "photo") // Exibido em caso de falha no carregamento
                            EmptyView()
                        Rectangle().fill(.black.opacity(0.2))
                    @unknown default:
//                        EmptyView()
                        Rectangle()
                            .fill(Color.blue)
                    }
                }
                    .frame(width: 350, height: 350)
                    .cornerRadius(30)
                    .padding()
                
                Spacer()
                
//                HStack(spacing: 40) {
                    Text("CBN RIO")
                        .foregroundColor(.white)
                        .font(.system(size: 25,  design: .default))
//                }
                .padding()
                
                HStack {
                    Spacer()
                    
                liveTag
                    
                    Spacer()
                }
                
               
                
              
                playControl
                
                
                Spacer()
                    .padding()
            }
        }
    }
    
    var liveTag: some View {
        Rectangle()
            .fill(Color.red)
//                        .resizable()
            .frame(width: 150, height: 33)
            .cornerRadius(14)
            .padding()
            .overlay(
                Text("AO VIVO")
                    .font(.system(size: 20, weight: .bold, design: .default))
                    .foregroundColor(.white)
                    .fontWeight(.bold)
            )
        
    }
    var hearderView: some View {
        HStack
        {
            closeButton
//                .font(.largeTitle)
//                .bold()
            Spacer()

            title
                .font(.title)
            
            Spacer()
            
            castButton
            
        }
        .padding(.top)
//        .font(.title)
        .font(.system(size: 32, weight: .regular))
    }
    
    var closeButton: some View {
        Button(action: {
            dismiss()
        }) {
            Image(systemName: "x.circle.fill")
                .foregroundColor(.white)
        }
    }
    var title : some View {
        Text("Modo Audio")
            .foregroundColor(.white)
//            .padding(.top)
    }
        
    }
    
    var castButton: some View {
        Button(action: {
        }) {
            Image(systemName: "airplay.audio")
                .foregroundColor(.white)
        }
    }
    
    
        
    var playControl: some View {
        HStack(spacing: 40) {
            backwardButton
            playButton
            forwardButton
        }
    }
    
    
    var backwardButton: some View {
        Button {
            
        } label: {
            Image(systemName: "backward.fill")
                .font(.system(size: 70, weight: .regular))
                .foregroundColor(.white)
        }
    }
    
    var playButton: some View {
        Button {
            
        } label: {
            Image(systemName: "play.circle")
                .font(.system(size: 70, weight: .regular))
                .foregroundColor(.white)
        }
    }
    
    var forwardButton: some View {
        Button {
            
        } label: {
            Image(systemName: "forward.fill")
                .font(.system(size: 70, weight: .regular))
                .foregroundColor(.white)
        }
    }
    



