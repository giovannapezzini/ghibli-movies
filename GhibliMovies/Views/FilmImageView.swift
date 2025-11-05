//
//  FilmImageView.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/03.
//

import SwiftUI

struct FilmImageView: View {
    var url: URL?
    
    init(url: URL?) {
        self.url = url
    }
    
    init(urlPath: String) {
        self.url = URL(string: urlPath)
    }

    var body: some View {
        AsyncImage(url: url) { phase in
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
    let url = URL.convertAssetImage(named: "bannerImage")
    FilmImageView(url: url)
        .frame(height: 300)
}

#Preview("poster image") {
    let url = URL.convertAssetImage(named: "posterImage")
    FilmImageView(url: url)
        .frame(height: 150)
}

