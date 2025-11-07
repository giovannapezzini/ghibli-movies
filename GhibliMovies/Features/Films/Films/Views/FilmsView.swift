//
//  FilmsView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/05.
//

import SwiftUI

struct FilmsView: View {
    let favoritesViewModel: FavoritesViewModel
    let filmsViewModel: FilmsViewModel

    var body: some View {
        NavigationStack {
            Group {
                switch filmsViewModel.state {
                case .idle:
                    Text("No films yet.")
                case .loading:
                    ProgressView {
                        Text("Loading...")
                    }
                case .loaded(let films):
                    FilmList(films: films,
                             favoritesViewModel: favoritesViewModel)
                case .error(let error):
                    Text(error)
                        .foregroundStyle(.pink)
                }
            }
            .navigationTitle("Ghibli Movies")
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .setBackgroundImage()
        }
    }
}

#Preview {
    @Previewable @State var favorites = FavoritesViewModel(storage: MockFavoriteStorage())
    @Previewable @State var films = FilmsViewModel(service: MockGhibliService())

    NavigationStack {
        FilmsView(favoritesViewModel: favorites,
                  filmsViewModel: films)
    }
    .task {
        await films.fetch()
        favorites.load()
    }
}
