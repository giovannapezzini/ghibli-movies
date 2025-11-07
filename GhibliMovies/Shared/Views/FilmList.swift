//
//  FilmList.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/10/31.
//

import SwiftUI

struct FilmList: View {
    let films: [Film]
    let favoritesViewModel: FavoritesViewModel

    var body: some View {
        List(films) { film in
            NavigationLink(value: film) {
                FilmRow(film: film,
                        favoritesViewModel: favoritesViewModel)
            }
        }
        .scrollContentBackground(.hidden)
        .navigationDestination(for: Film.self) { film in
            FilmDetailView(film: film,
                           favoritesViewModel: favoritesViewModel)
        }
    }
}

private struct FilmRow: View {
    let film: Film
    let favoritesViewModel: FavoritesViewModel

    var body: some View {
        HStack(alignment: .top) {
            FilmImageView(urlPath: film.image)
                .frame(width: 100, height: 150)
            
            VStack(alignment: .leading) {
                HStack {
                    Text(film.title)
                        .bold()
                    
                    Spacer()
                    
                    FavoriteButton(filmID: film.id,
                                   favoritesViewModel: favoritesViewModel)
                }
                .padding(.bottom, 5)

                Text("Directed by \(film.director)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Text("Released: \(film.releaseYear)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.top, 5)
    }
}

#Preview {
    @State @Previewable var favorites = FavoritesViewModel(storage: MockFavoriteStorage())
    
    NavigationStack {
        FilmList(films: [Film.example, Film.exampleFavorite],
                 favoritesViewModel: favorites)
    }
    .task {
        favorites.load()
    }
}
