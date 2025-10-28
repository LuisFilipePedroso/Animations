//
//  ContentView.swift
//  Animations
//
//  Created by Luis Filipe Pedroso on 28/10/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var isPresented: Bool = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                Button {
                    withAnimation(.easeInOut(duration: 0.4)) {
                        isPresented.toggle()
                    }
                } label: {
                    Text("My button")
                        .foregroundStyle(.white)
                        .frame(width: 180, height: 48)
                        .background(.purple.gradient, in: .capsule)
                }
            }
        }
        .navigationTitle("Documents")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaBar(edge: .bottom) {
            RoundedRectangle(cornerRadius: isPresented ? 50 : 25)
                .fill(.white)
                .overlay {
                    if isPresented {
                        Text("Hello from the bottom")
                            .foregroundStyle(.black)
                    }
                }
                .rotationEffect(isPresented ? Angle(degrees: 360) : Angle(degrees: 0))
                .scaleEffect(isPresented ? 1 : 0.6)
                .frame(
                    width: isPresented ? 300 : 100,
                    height: isPresented ? 200 : 100,
                )
            
        }
    }
}

#Preview {
    ContentView()
}
