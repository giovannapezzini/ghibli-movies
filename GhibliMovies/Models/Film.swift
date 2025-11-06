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

    // MARK: - Preview
    static var example: Film {
        let bannerURL = URL.convertAssetImage(named: "bannerImage")
        let posterURL = URL.convertAssetImage(named: "posterImage")
        
        return Film(id: "id",
                    title: "Castle in the Sky",
                    description: "The orphan Sheeta inherited a mysterious crystal that links her to the mythical sky-kingdom of Laputa. With the help of resourceful Pazu and a rollicking band of sky pirates, she makes her way to the ruins of the once-great civilization. Sheeta and Pazu must outwit the evil Muska, who plans to use Laputa's science to make himself ruler of the world.",
                    director: "Hayao Miyazaki",
                    producer: "Isao Takahata",
                    releaseYear: "1986",
                    duration: "124",
                    score: "95",
                    image: posterURL?.absoluteString ?? "",
                    bannerImage: bannerURL?.absoluteString ?? "",
                    people: ["https://ghibliapi.vercel.app/people/598f7048-74ff-41e0-92ef-87dc1ad980a9"])
    }

    static var exampleFavorite: Film {
        let bannerURL = URL.convertAssetImage(named: "bannerImage")
        let posterURL = URL.convertAssetImage(named: "posterImage")
        
        return Film(id: "2baf70d1-42bb-4437-b551-e5fed5a87abe",
                    title: "Castle in the Sky",
                    description: "The orphan Sheeta inherited a mysterious crystal that links her to the mythical sky-kingdom of Laputa. With the help of resourceful Pazu and a rollicking band of sky pirates, she makes her way to the ruins of the once-great civilization. Sheeta and Pazu must outwit the evil Muska, who plans to use Laputa's science to make himself ruler of the world.",
                    director: "Hayao Miyazaki",
                    producer: "Isao Takahata",
                    releaseYear: "1986",
                    duration: "124",
                    score: "95",
                    image: posterURL?.absoluteString ?? "",
                    bannerImage: bannerURL?.absoluteString ?? "",
                    people: ["https://ghibliapi.vercel.app/people/598f7048-74ff-41e0-92ef-87dc1ad980a9"])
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
