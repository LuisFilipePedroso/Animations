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
    /// View Properties
    @State private var trigger: Bool = false
    @State private var displayingSymbol: String = ""
    @State private var nextSymbol: String = ""
    
    var body: some View {
        Canvas { ctx, size in
            ctx.addFilter(.alphaThreshold(min: 0.4, color: config.foregroundColor))
            
            if let renderedImage = ctx.resolveSymbol(id: 0) {
                ctx.draw(renderedImage, at: CGPoint(x: size.width / 2, y: size.height / 2))
            }
        } symbols: {
            ImageView()
                .tag(0)
        }
        .frame(width: config.frame.width, height: config.frame.height)
        .onChange(of: symbol) { oldValue, newValue in
            trigger.toggle()
            nextSymbol = newValue
        }
        .task {
            guard displayingSymbol == "" else {
                return
            }
            
            displayingSymbol = symbol
        }
    }
    
    @ViewBuilder
    func ImageView() -> some View {
        KeyframeAnimator(initialValue: CGFloat.zero, trigger: trigger) { radius in
            Image(systemName: displayingSymbol == "" ? symbol : displayingSymbol)
                 .font(config.font)
                 /// The radius is important in morphing the symbol
                 .blur(radius: radius)
                 .frame(width: config.frame.width, height: config.frame.height)
                /// The radius begins at zero and progresses to the described radius before returning to zero. When the radius reaches the described radius value, it indicates that it is in the middle of the morph effect, and when this occurs, I will replace the symbol with the new symbol image, resulting in a beautiful morphing effect.
                 .onChange(of: radius) { oldValue, newValue in
                     if newValue.rounded() == config.radius {
                        /// Animating Symbol Change
                         withAnimation(config.symbolAnimation) {
                             displayingSymbol = nextSymbol
                         }
                     }
                 }
        } keyframes: { _ in
            CubicKeyframe(config.radius, duration: config.keyFrameDuration)
            CubicKeyframe(0, duration: config.keyFrameDuration)
        }
    }
    
}

#Preview {
    MorphingSymbolView(
        symbol: "gearshape.fill",
        config: MorphingSymbolViewConfig.preview
    )
}
