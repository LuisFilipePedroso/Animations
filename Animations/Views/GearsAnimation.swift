//
//  GearsAnimation.swift
//  Animations
//
//  Created by Luis Filipe Pedroso on 29/10/25.
//

import SwiftUI

struct GearsAnimation: View {
    @State private var angle: Double = 0
    
    let symbol = "gearshape.fill"
    
    var body: some View {
        VStack(spacing: -22) {
            Image(systemName: symbol)
                .resizable()
                .rotationEffect(.degrees(angle))
                .animation(.linear(duration: 2).repeatForever(autoreverses: false), value: angle)
                .frame(width: 200, height: 200)
                .aspectRatio(contentMode: .fill)
                .onAppear {
                    angle = 360
                }
            Image(systemName: symbol)
                .resizable()
                .rotationEffect(.degrees(22))
                .rotationEffect(.degrees(angle))
                .animation(.linear(duration: 2).repeatForever(autoreverses: false), value: angle)
                .frame(width: 200, height: 200)
                .aspectRatio(contentMode: .fill)
                .onAppear {
                    angle = 360
                }
        }
    }
}

#Preview {
    GearsAnimation()
}
