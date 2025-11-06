//
//  MockFavoriteStorage.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/06.
//

import Foundation

struct MockFavoriteStorage: FavoriteStorage {
    func load() -> Set<String> {
        return ["2baf70d1-42bb-4437-b551-e5fed5a87abe"]
    }

    func save(favoriteIDs: Set<String>) { }
}
