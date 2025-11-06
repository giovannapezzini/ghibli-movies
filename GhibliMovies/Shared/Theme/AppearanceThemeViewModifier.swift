//
//  AppearanceThemeViewModifier.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/06.
//

import SwiftUI

struct AppearanceThemeViewModifier: ViewModifier {
    @AppStorage(UserDefaultsKeys.appearanceTheme)
    private var appearanceTheme: AppearanceTheme = .system
    
    func body(content: Content) -> some View {
        content
            .preferredColorScheme(scheme())
    }

    private func scheme() -> ColorScheme? {
        switch appearanceTheme {
        case .dark:
            return .dark
        case .light:
            return .light
        case .system:
            return nil
        }
    }
}

extension View {
    func setAppearanceTheme() -> some View {
        modifier(AppearanceThemeViewModifier())
    }
}
