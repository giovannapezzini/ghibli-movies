//
//  FavoritesView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/05.
//

import SwiftUI

struct FavoritesView: View {
    let filmsViewModel: FilmsViewModel

    var body: some View {
        Text("Favorites")
    }
}

#Preview {
    FavoritesView(filmsViewModel: .init(service: MockGhibliService()))
}
