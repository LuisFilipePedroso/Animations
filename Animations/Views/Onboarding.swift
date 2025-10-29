//
//  Onboarding.swift
//  Animations
//
//  Created by Luis Filipe Pedroso on 29/10/25.
//

import SwiftUI

struct Onboarding: View {
    /// View Properties
    @State private var activePage: Page = .page1
    
    var body: some View {
        GeometryReader {
            let size = $0.size
            
            VStack {
                Spacer(minLength: 0)
                
                MorphingSymbolView(
                    symbol:  activePage.rawValue,
                    config: .init(
                        font: .system(size: 150, weight: .bold),
                        frame: .init(width: 250, height: 200),
                        radius: 30,
                        foregroundColor: .white)
                )
                
                Spacer(minLength: 0)
            }
            .frame(maxWidth: .infinity)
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
