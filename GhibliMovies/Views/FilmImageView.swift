//
//  FilmImageView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/03.
//

import SwiftUI

struct FilmImageView: View {
    var urlPath: String

    var body: some View {
        AsyncImage(url: URL(string: urlPath)) { phase in
            switch phase {
            case .empty:
                Color(white: 0.8)
                    .overlay {
                        ProgressView()
                            .controlSize(.large)
                    }
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
            case .failure:
                Text("Could not get image")
            @unknown default:
                fatalError()
            }
        }
    }
}

#Preview("banner image") {
    FilmImageView(urlPath: MockGhibliService().fetchFilm().bannerImage)
        .frame(height: 300)
}

#Preview("poster image") {
    FilmImageView(urlPath: MockGhibliService().fetchFilm().image)
        .frame(height: 150)
}
