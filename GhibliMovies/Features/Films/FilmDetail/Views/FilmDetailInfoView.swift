//
//  FilmDetailInfoView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/06.
//

import SwiftUI

struct FilmDetailInfoView: View {
    var film: Film

    var body: some View {
        VStack(alignment: .leading) {
            InfoRow(label: "Director", value: film.director)
            InfoRow(label: "Producer", value: film.producer)
            InfoRow(label: "Release Date", value: film.releaseYear)
            InfoRow(label: "Running Time", value: "\(film.duration) minutes")
            InfoRow(label: "Score", value: "\(film.score)/100")
        }
    }
}

private struct InfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .bold()
                .frame(width: 130, alignment: .leading)
            
            Text(value)
        }
    }
}
