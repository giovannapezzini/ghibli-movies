//
//  FavoritesView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/05.
//

import SwiftUI

struct FavoritesView: View {
    let favoritesViewModel: FavoritesViewModel
    let filmsViewModel: FilmsViewModel

    var films: [Film] {
        let favorites = favoritesViewModel.favoriteIDs
        switch filmsViewModel.state {
        case .loaded(let films):
            return films.filter { favorites.contains($0.id) }
        default:
            return []
        }
    }

    var body: some View {
        NavigationStack {
            Group {
                if films.isEmpty {
                    ContentUnavailableView("No favorites yet", systemImage: "heart")
                } else {
                    FilmList(films: films,
                             favoritesViewModel: favoritesViewModel)
                }
            }
            .navigationTitle("Favorites")
            .setBackgroundImage()
        }
    }
}

#Preview {
    @Previewable @State var favorites = FavoritesViewModel(storage: MockFavoriteStorage())
    @Previewable @State var films = FilmsViewModel(service: MockGhibliService())

    NavigationStack {
        FavoritesView(favoritesViewModel: favorites,
                      filmsViewModel: films)
    }
    .task {
        await films.fetch()
        favorites.load()
    }
}
