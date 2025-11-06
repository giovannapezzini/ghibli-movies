//
//  FavoritesViewModel.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/06.
//

import Foundation
import Observation

@Observable
class FavoritesViewModel {
    private var favoriteIDs: Set<String> = []
    private let favoritesKey = "GhibliExplorer.FavoriteFilms"

    func load() {
        let array = UserDefaults.standard.stringArray(forKey: favoritesKey) ?? []
        favoriteIDs = Set(array)
    }

    func save() {
        UserDefaults.standard.set(favoritesKey, forKey: favoritesKey)
    }

    func toggleFavorite(filmID: String) {
        if favoriteIDs.contains(filmID) {
            favoriteIDs.remove(filmID)
        } else {
            favoriteIDs.insert(filmID)
        }
        
        save()
    }

    func isFavorite(filmID: String) -> Bool {
        return favoriteIDs.contains(filmID)
    }
}
