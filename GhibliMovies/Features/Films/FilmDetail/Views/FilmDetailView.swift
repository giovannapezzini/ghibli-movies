//
//  FilmDetailView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/03.
//

import SwiftUI

struct FilmDetailView: View {
    let film: Film
    let favoritesViewModel: FavoritesViewModel
    @State private var filmDetailViewModel = FilmDetailViewModel()

    var body: some View {
        ScrollView {
            FilmImage(urlPath: film.bannerImage)
                .frame(height: 400)
                .clipped()
                .ignoresSafeArea(.container, edges: .top)
                .containerRelativeFrame(.horizontal)
            
            VStack(alignment: .leading, spacing: 10) {
                Text(film.title)
                    .font(.title)
                    .bold()
                
                FilmDetailInfoView(film: film)
                
                Divider()
                
                Text("Description")
                    .font(.headline)
                
                Text(film.description)
                
                Divider()
                
                FilmDetailCharactersView(filmDetailViewModel: filmDetailViewModel)
            }
            .padding()
        }
        .ignoresSafeArea(.container, edges: .top)
        .toolbar {
            FavoriteButton(filmID: film.id,
                           favoritesViewModel: favoritesViewModel)
        }
        .task {
            await filmDetailViewModel.fetch(for: film)
        }
    }
}

#Preview {
    NavigationStack {
        FilmDetailView(film: Film.example,
                       favoritesViewModel: .init(storage: MockFavoriteStorage()))
    }
}
