//
//  Film.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/10/31.
//

import Foundation
import Playgrounds

struct Film: Codable, Identifiable, Equatable, Hashable {
    let id: String
    let title: String
    let description: String
    let director: String
    let producer: String
    let releaseYear: String
    let duration: String
    let score: String
    let image: String
    let bannerImage: String
    let people: [String]

    enum CodingKeys: String, CodingKey {
        case id, title, description, director, producer, image, people
        case bannerImage = "movie_banner"
        case duration = "running_time"
        case releaseYear = "release_date"
        case score = "rt_score"
    }
}

#Playground {
    let url = URL(string: "https://ghibliapi.vercel.app/films")!
    do {
        let (data, response) = try await URLSession.shared.data(from: url)
        let result = try JSONDecoder().decode([Film].self, from: data)
        print(result)
    } catch {
        print(error)
    }
}
