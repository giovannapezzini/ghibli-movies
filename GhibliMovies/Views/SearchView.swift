//
//  SearchView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/05.
//

import SwiftUI

struct SearchView: View {
    @State private var text: String = ""
    var favoritesViewModel: FavoritesViewModel
    var searchFilmsViewModel: SearchFilmsViewModel

    var body: some View {
        NavigationStack {
            VStack {
                switch searchFilmsViewModel.state {
                case .idle:
                    EmptyView()
                case .loading:
                    ProgressView()
                case .loaded(let films):
                    FilmListView(films: films,
                                 favoritesViewModel: favoritesViewModel)
                case .error(let error):
                    Text(error)
                }
            }
            .searchable(text: $text)
            .task(id: text) {
                await searchFilmsViewModel.fetch(for: text)
            }
        }
    }
}

#Preview {
    @Previewable @State var favorites = FavoritesViewModel(storage: MockFavoriteStorage())
    @Previewable @State var searchFilms = SearchFilmsViewModel(service: MockGhibliService())

    NavigationStack {
        SearchView(favoritesViewModel: favorites,
                   searchFilmsViewModel: searchFilms)
    }
}
