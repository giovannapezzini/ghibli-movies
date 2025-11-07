//
//  FilmDetailCharactersView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/06.
//

import SwiftUI

struct FilmDetailCharactersView: View {
    let filmDetailViewModel: FilmDetailViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Characters")
                .font(.headline)
            
            switch filmDetailViewModel.state {
            case .idle:
                EmptyView()
            case .loading:
                ProgressView()
            case .loaded(let people):
                if people.isEmpty {
                    Text("No info available")
                        .font(.callout)
                        .foregroundColor(.secondary)
                } else {
                    CharacterListView(people: people)
                }
            case .error(let error):
                Text(error)
                    .foregroundStyle(.pink)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(uiColor: .systemGray6))
        .clipShape(.rect(cornerRadius: 12))
    }
}

private struct CharacterListView: View {
    let people: [Person]
    
    var body: some View {
        ForEach(people) { person in
            Text(person.name)
                .font(.callout)
            VStack(alignment: .leading) {
                Label("Gender: \(person.gender) • Age: \(person.age)", systemImage: "person")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    let filmDetailViewModel: FilmDetailViewModel = .init(service: MockGhibliService())

    NavigationStack {
        FilmDetailCharactersView(filmDetailViewModel: filmDetailViewModel)
    }
    .task {
        await filmDetailViewModel.fetch(for: .example)
    }
}
