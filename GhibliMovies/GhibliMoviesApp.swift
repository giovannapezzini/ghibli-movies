//
//  GhibliMoviesApp.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/10/31.
//

import SwiftUI

@main
struct GhibliMoviesApp: App {
    var body: some Scene {
        WindowGroup {
            FilmListView(filmsViewModel: .init())
        }
    }
}
