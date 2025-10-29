//
//  MorphingSymbolView.swift
//  Animations
//
//  Created by Luis Filipe Pedroso on 29/10/25.
//

import SwiftUI

struct MorphingSymbolView: View {
    var symbol: String
    var config: MorphingSymbolViewConfig
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    MorphingSymbolView(
        symbol: "gearshape.fill",
        config: MorphingSymbolViewConfig.preview
    )
}
