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
    private(set) var favoriteIDs: Set<String> = []
    private let storage: FavoriteStorage

    init(storage: FavoriteStorage = DefaultFavoriteStorage()) {
        self.storage = storage
    }

    func load() {
        favoriteIDs = storage.load()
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

    private func save() {
        storage.save(favoriteIDs: favoriteIDs)
    }
}
