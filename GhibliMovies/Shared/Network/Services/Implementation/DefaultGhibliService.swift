//
//  DefaultGhibliService.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/10/31.
//

import Foundation

struct DefaultGhibliService: GhibliService {
    func fetch<T: Decodable>(from urlString: String) async throws -> T {
        guard let url = URL(string: urlString) else {
            throw APIError.invalidURL
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                throw APIError.invalidResponse
            }
            
            return try JSONDecoder().decode(T.self, from: data)
        } catch let error as DecodingError {
            throw APIError.decoding(error)
        } catch let error as URLError {
            throw APIError.networkError(error)
        }
    }

    func fetchFilms() async throws -> [Film] {
        return try await fetch(from: "https://ghibliapi.vercel.app/films")
    }

    func fetchPerson(from urlString: String) async throws -> Person? {
        guard isValidPersonURL(urlString: urlString) else { return nil }
        return try await fetch(from: urlString)
    }

    func searchFilm(_ searchTerm: String) async throws -> [Film] {
        let allFilms = try await fetchFilms()
        return allFilms.filter { $0.title.localizedStandardContains(searchTerm) }
    }

    private func isValidPersonURL(urlString: String) -> Bool {
        let baseURL = "https://ghibliapi.vercel.app/people/"
        return urlString.count > baseURL.count
    }
}
