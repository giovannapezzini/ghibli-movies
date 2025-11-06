//
//  FavoriteStorage.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/06.
//

import Foundation

protocol FavoriteStorage {
    func load() -> Set<String>
    func save(favoriteIDs: Set<String>)
}
