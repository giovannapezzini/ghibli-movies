//
//  FilmsView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/05.
//

import SwiftUI

struct FilmsView: View {
    let filmsViewModel: FilmsViewModel

    var body: some View {
        NavigationStack {
            FilmListView(filmsViewModel: filmsViewModel)
                .navigationTitle("Ghibli Movies")
        }
        .task {
            await filmsViewModel.fetch()
        }
    }
}

#Preview {
    FilmsView(filmsViewModel: .init(service: MockGhibliService()))
}
