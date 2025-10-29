//
//  Onboarding.swift
//  Animations
//
//  Created by Luis Filipe Pedroso on 29/10/25.
//

import SwiftUI

struct Onboarding: View {
    var body: some View {
        GeometryReader {
            let size = $0.size
            
            VStack {
                
            }
        }
        .background {
            Rectangle()
                .fill(.black.gradient)
                .ignoresSafeArea()
        }
    }
}

#Preview {
    Onboarding()
}
