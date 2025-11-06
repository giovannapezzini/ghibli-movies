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
    private var currentSearchTerm: String = ""

    init(service: GhibliService = DefaultGhibliService()) {
        self.service = service
    }

    func fetch(for searchTerm: String) async {
        currentSearchTerm = searchTerm

        guard !searchTerm.isEmpty else {
            state = .idle
            return
        }

        state = .loading

        try? await Task.sleep(for: .milliseconds(500))
        guard !Task.isCancelled else { return }

        do {
            let films = try await service.searchFilm(searchTerm)
            state = .loaded(films)
        } catch {
            setError(error, for: searchTerm)
        }
    }
    
    func setError(_ error: Error, for searchTerm: String) {
        guard currentSearchTerm == searchTerm else { return }
        if let error = error as? APIError {
            state = .error(error.errorDescription ?? "Unknown error")
        } else {
            state = .error("Unknown error")
        }
    }
}
