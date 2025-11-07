//
//  BackgroundImageViewModifier.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/06.
//

import SwiftUI

struct BackgroundImageViewModifier: ViewModifier {
    @AppStorage(UserDefaultsKeys.appearanceTheme)
    private var appearanceTheme: AppearanceTheme = .system
    
    @Environment(\.colorScheme) var colorScheme

    func body(content: Content) -> some View {
        content
            .background(
                image()
                    .resizable()
                    .scaledToFill()
                    .edgesIgnoringSafeArea(.all)
            )
    }
    
    private func image() -> Image {
        switch appearanceTheme {
        case .dark:
            return Image("totoro")
        case .light:
            return Image("castle")
        case .system:
            return Image(colorScheme == .light ? "castle" : "totoro")
        }
    }
}

extension View {
    func setBackgroundImage() -> some View {
        modifier(BackgroundImageViewModifier())
    }
}
