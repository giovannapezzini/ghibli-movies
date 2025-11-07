//
//  FilmsViewModel.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/10/31.
//

import Foundation
import Observation

@Observable
class FilmsViewModel {
    var state: LoadingState<[Film]> = .idle

    private let service: GhibliService
    
    init(service: GhibliService = DefaultGhibliService()) {
        self.service = service
    }

    func fetch() async {
        guard !state.isLoading || state.error != nil else { return }

        state = .loading

        do {
            let films = try await service.fetchFilms()
            state = .loaded(films)
        } catch let error as APIError {
            state = .error(error.errorDescription ?? "Unknown error")
        } catch {
            state = .error("Unknown error")
        }
    }
}
