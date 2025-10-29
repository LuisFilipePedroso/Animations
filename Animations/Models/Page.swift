//
//  Page.swift
//  Animations
//
//  Created by Luis Filipe Pedroso on 29/10/25.
//

import Foundation

enum Page: String, CaseIterable {
    
    case page1 = "playstation.logo"
    case page2 = "gamecontroller.fill"
    case page3 = "link.icloud.fill"
    case page4 = "text.bubble.fill"
    
    var title: String {
        switch self {
            case .page1: "Welcome to PlayStation"
            case .page2: "DualSense wireless controller"
            case .page3: "PlayStation Remote Play"
            case .page4: "Connect with People"
        }
    }
    
    var subtitle: String {
        switch self {
            case .page1: "Discover the latest games and exclusive content"
            case .page2: "Connect with friends and family, or play solo"
            case .page3: "Play on any device, anywhere"
            case .page4: "Share your gaming moments with friends and family"
        }
    }

    var index: CGFloat {
        switch self {
            case .page1: return 0
            case .page2: return 1
            case .page4: return 2
            case .page3: return 3
        }
    }
    
    /// Fetches the next page, if it's not the last page
    var nextPage: Page {
        let index = Int(self.index) + 1
        
        if index < 4 {
            return Page.allCases[index]
        }
        
        return self
    }
    
    /// Fetches the next page, if it's not the first page
    var previousPage: Page {
        let index = Int(self.index) - 1
        
        if index >= 0 {
            return Page.allCases[index]
        }
        
        return self
    }
}
