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
                HStack {
                    FilmImageView(urlPath: film.image)
                        .frame(width: 100, height: 150)
                    Text(film.title)
                }
            }
        }
        .navigationDestination(for: Film.self) { film in
            FilmDetailView(film: film)
        }
    }
}

#Preview {
    FilmListView(films: [MockGhibliService().fetchFilm()],
                 favoritesViewModel: .init(storage: MockFavoriteStorage()))
}
