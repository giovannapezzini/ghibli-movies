//
//  MockGhibliService.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/10/31.
//

import Foundation

struct MockGhibliService: GhibliService {
    private struct SampleData: Decodable {
        let films: [Film]
        let people: [Person]
    }

    private func loadSampleData() throws -> SampleData {
        guard let url = Bundle.main.url(forResource: "SampleData", withExtension: "json") else {
            throw APIError.invalidURL
        }
        
        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode(SampleData.self, from: data)
        } catch let error as DecodingError {
            throw APIError.decoding(error)
        } catch let error as URLError {
            throw APIError.networkError(error)
        }
    }

    // MARK: Protocol conformance
    func fetchFilms() async throws -> [Film] {
        let data = try loadSampleData()
        return data.films
    }

    func fetchPerson(from urlString: String) async throws -> Person? {
        let data = try loadSampleData()
        return data.people.first
    }

    func searchFilm(_ searchTerm: String) async throws -> [Film] {
        let data = try loadSampleData()
        return data.films.filter { $0.title.localizedStandardContains(searchTerm) }
    }

    // MARK: Preview/testing only
    func fetchFilm() -> Film {
        let data = try! loadSampleData()
        return data.films.first!
    }
}
