//
//  FavoritesView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/05.
//

import SwiftUI

struct FavoritesView: View {
    let filmsViewModel: FilmsViewModel

    // TODO: Get favorites
    var films: [Film] = []

    var body: some View {
        NavigationStack {
            FilmListView(films: films)
                .navigationTitle("Favorites")
        }
    }
}

#Preview {
    FavoritesView(filmsViewModel: .init(service: MockGhibliService()))
}
