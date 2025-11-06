//
//  DefaultFavoriteStorage.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/06.
//

import Foundation

struct DefaultFavoriteStorage: FavoriteStorage {
    private let favoritesKey = "GhibliExplorer.FavoriteFilms"

    func load() -> Set<String> {
        let array = UserDefaults.standard.stringArray(forKey: favoritesKey) ?? []
        return Set(array)
    }

    func save(favoriteIDs: Set<String>) {
        UserDefaults.standard.set(Array(favoriteIDs), forKey: favoritesKey)
    }
}
