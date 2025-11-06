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
                    FilmListView(films: films,
                                 favoritesViewModel: favoritesViewModel)
                case .error(let error):
                    Text(error)
                        .foregroundStyle(.pink)
                }
            }
            .navigationTitle("Ghibli Movies")
        }
        .task {
            await filmsViewModel.fetch()
        }
    }
}

#Preview {
    FilmsView(favoritesViewModel: .init(storage: MockFavoriteStorage()),
              filmsViewModel: .init(service: MockGhibliService()))
}
