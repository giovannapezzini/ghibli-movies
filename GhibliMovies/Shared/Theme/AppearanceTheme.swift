//
//  AppearanceTheme.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/06.
//

enum AppearanceTheme: String, Identifiable, CaseIterable {
    case light
    case dark
    case system
    
    var id: Self { return self }
}
