//
//  FavoriteButton.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/06.
//

import SwiftUI

struct FavoriteButton: View {
    let filmID: String
    let favoritesViewModel: FavoritesViewModel

    var isFavorite: Bool {
        return favoritesViewModel.isFavorite(filmID: filmID)
    }

    var body: some View {
        Button {
            favoritesViewModel.toggleFavorite(filmID: filmID)
        } label: {
            Image(systemName: isFavorite ? "heart.fill" : "heart")
                .foregroundStyle(isFavorite ? Color.pink : Color.gray)
        }
        .buttonStyle(.plain)
    }
}
