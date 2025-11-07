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
            VStack {
                FilmImageView(urlPath: film.bannerImage)
                    .frame(height: 300)
                    .clipped()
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
                    
                    Text("Characters")
                        .font(.headline)
                    
                    switch filmDetailViewModel.state {
                    case .idle:
                        EmptyView()
                    case .loading:
                        ProgressView()
                    case .loaded(let people):
                        ForEach(people) { person in
                            Text(person.name)
                        }
                    case .error(let error):
                        Text(error)
                            .foregroundStyle(.pink)
                    }
                }
                .padding()
            }
        }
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
