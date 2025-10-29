//
//  MorphingSymbolViewConfig.swift
//  Animations
//
//  Created by Luis Filipe Pedroso on 29/10/25.
//

import SwiftUI

struct MorphingSymbolViewConfig {
    var font: Font
    var frame: CGSize
    var radius: CGFloat
    var foregroundColor: Color
    var keyFrameDuration: CGFloat = 0.4
    var symbolAnimation: Animation = .smooth(duration: 0.5, extraBounce: 0)
}
