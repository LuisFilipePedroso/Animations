//
//  ContentView.swift
//  Animations
//
//  Created by Luis Filipe Pedroso on 28/10/25.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
        Onboarding()
            .environment(\.colorScheme, .dark)
    }
}

#Preview {
    ContentView()
}
