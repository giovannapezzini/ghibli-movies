//
//  FilmDetailViewModel.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/01.
//

import Foundation
import Observation
import Playgrounds

@Observable
class FilmDetailViewModel {
    enum State: Equatable {
        case idle
        case loading
        case loaded([Person])
        case error(String)
    }

    var state: State = .idle

    private let service: GhibliService

    init(service: GhibliService = DefaultGhibliService()) {
        self.service = service
    }

    func fetch(for film: Film) async {
        guard state != .loading else { return }
        state = .loading

        do {
            var loadedPeople: [Person] = []

            try await withThrowingTaskGroup(of: Person.self) { group in
                for person in film.people {
                    group.addTask {
                        try await self.service.fetchPerson(from: person)
                    }
                }
                
                for try await person in group {
                    loadedPeople.append(person)
                }
            }
            
            state = .loaded(loadedPeople)
        } catch let error as APIError {
            state = .error(error.errorDescription ?? "Unknown error")
        } catch {
            state = .error("Unknown error")
        }
    }
}

#Playground {
    let mock = MockGhibliService()
    let vm = FilmDetailViewModel(service: mock)
    let film = mock.fetchFilm()
    
    await vm.fetch(for: film)
    
    switch vm.state {
    case .idle:
        print("idle")
    case .loading:
        print("loading")
    case .loaded(let people):
        for person in people {
            print(person)
        }
    case .error(let error):
        print(error)
    }
}
