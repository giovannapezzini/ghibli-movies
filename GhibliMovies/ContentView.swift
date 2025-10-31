//
//  ContentView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/10/31.
//

import SwiftUI

struct ContentView: View {
    @State private var filmsViewModel = FilmsViewModel()

    var body: some View {
        List(filmsViewModel.films) {
            Text($0.title)
        }
        .task {
            await filmsViewModel.fetchFilms()
        }
    }
}

#Preview {
    ContentView()
}
