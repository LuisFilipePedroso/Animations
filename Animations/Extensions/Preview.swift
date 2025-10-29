//
//  MorphingSymbolViewConfig.swift
//  Animations
//
//  Created by Luis Filipe Pedroso on 29/10/25.
//

import SwiftUI

extension MorphingSymbolViewConfig {
    
    static var preview: MorphingSymbolViewConfig {
        return MorphingSymbolViewConfig(
            font: .system(size: 100, weight: .bold),
            frame: CGSize(width: 250, height: 200),
            radius: 16,
            foregroundColor: .black
        )
    }
}
