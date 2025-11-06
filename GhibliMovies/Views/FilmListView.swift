//
//  ContentView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/10/31.
//

import SwiftUI

struct FilmListView: View {
    let films: [Film]
    let favoritesViewModel: FavoritesViewModel

    var body: some View {
        List(films) { film in
            NavigationLink(value: film) {
                FilmRow(film: film,
                        favoritesViewModel: favoritesViewModel)
            }
        }
        .navigationDestination(for: Film.self) { film in
            FilmDetailView(film: film)
        }
    }
}

private struct FilmRow: View {
    let film: Film
    let favoritesViewModel: FavoritesViewModel

    var isFavorite: Bool {
        return favoritesViewModel.isFavorite(filmID: film.id)
    }

    var body: some View {
        HStack {
            FilmImageView(urlPath: film.image)
                .frame(width: 100, height: 150)
            
            Text(film.title)
            
            Button {
                favoritesViewModel.toggleFavorite(filmID: film.id)
            } label: {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .foregroundStyle(isFavorite ? Color.pink : Color.gray)
            }
            .buttonStyle(.plain)
        }
    }
}

#Preview {
    @State @Previewable var favorites = FavoritesViewModel(storage: MockFavoriteStorage())

    NavigationStack {
        FilmListView(films: [Film.example, Film.exampleFavorite],
                     favoritesViewModel: favorites)
    }
    .task {
        favorites.load()
    }
}
