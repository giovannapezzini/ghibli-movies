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
    enum State: Equatable {
        case idle
        case loading
        case loaded([Film])
        case error(String)
    }
    
    var state: State = .idle
    var films: [Film] = []

    private let service: GhibliService
    
    init(service: GhibliService = DefaultGhibliService()) {
        self.service = service
    }

    func fetch() async {
        guard state == .idle else { return }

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
