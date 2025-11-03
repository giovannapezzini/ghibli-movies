//
//  FilmDetailView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/03.
//

import SwiftUI

struct FilmDetailView: View {
    var film: Film

    var body: some View {
        Text(film.title)
    }
}

#Preview {
    FilmDetailView(film: MockGhibliService().fetchFilm())
}
