//
//  BasicAnimations.swift
//  Animations
//
//  Created by Luis Filipe Pedroso on 29/10/25.
//

import SwiftUI

struct BasicAnimations: View {
    
    @State private var isPresented: Bool = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()
                
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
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
            Image(systemName: isPresented ? "heart.fill" : "heart")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .contentTransition(.symbolEffect(.replace))
                .frame(width: 40, height: 40)
//            Text(isPresented ? "Presented" : "Not presented")
//                .contentTransition(.opacity)
            //            RoundedRectangle(cornerRadius: isPresented ? 50 : 25)
            //                .fill(.white)
            //                .overlay {
            //                    if isPresented {
            //                        Text("Hello from the bottom")
            //                            .foregroundStyle(.black)
            //                    }
            //                }
            //                .frame(
            //                    width: isPresented ? 300 : 100,
            //                    height: isPresented ? 200 : 100,
            //                )
            //                .rotationEffect(Angle(degrees: isPresented ? 360 : 0))
            //                .scaleEffect(isPresented ? 1 : 0.6)
            //
            //        }
        }
    }
}


#Preview {
    BasicAnimations()
}
