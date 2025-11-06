//
//  ContentView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/05.
//

import SwiftUI

struct ContentView: View {
    @State private var favoritesViewModel = FavoritesViewModel()
    @State private var filmsViewModel = FilmsViewModel()
    @State private var searchFilmsViewModel = SearchFilmsViewModel()

    var body: some View {
        TabView {
            Tab("Movies", systemImage: "movieclapper") {
                FilmsView(favoritesViewModel: favoritesViewModel,
                          filmsViewModel: filmsViewModel)
            }
            Tab("Favorites", systemImage: "heart") {
                FavoritesView(favoritesViewModel: favoritesViewModel,
                              filmsViewModel: filmsViewModel)
            }
            Tab("Settings", systemImage: "gear") {
                SettingsView()
            }
            Tab(role: .search) {
                SearchView(favoritesViewModel: favoritesViewModel,
                           searchFilmsViewModel: searchFilmsViewModel)
            }
        }
        .task {
            favoritesViewModel.load()
            await filmsViewModel.fetch()
        }
        .setAppearanceTheme()
    }
}

#Preview {
    ContentView()
}
