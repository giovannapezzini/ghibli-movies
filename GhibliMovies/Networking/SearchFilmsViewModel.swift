//
//  SearchFilmsViewModel.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/06.
//

import Foundation
import Observation

@Observable
class SearchFilmsViewModel {
    var state: LoadingState<[Film]> = .idle

    private let service: GhibliService
    
    init(service: GhibliService = DefaultGhibliService()) {
        self.service = service
    }

    func fetch(for searchTerm: String) async {
        try? await Task.sleep(for: .milliseconds(500))
        guard !Task.isCancelled else { return }

        guard !searchTerm.isEmpty else {
            state = .idle
            return
        }

        state = .loading

        do {
            let films = try await service.searchFilm(searchTerm)
            state = .loaded(films)
        } catch let error as APIError {
            state = .error(error.errorDescription ?? "Unknown error")
        } catch {
            state = .error("Unknown error")
        }
    }
}
