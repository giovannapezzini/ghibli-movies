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
    var people: [Person] = []

    private let service: GhibliService

    init(service: GhibliService = DefaultGhibliService()) {
        self.service = service
    }

    func fetch(for film: Film) async {
        do {
            try await withThrowingTaskGroup(of: Person.self) { group in
                for person in film.people {
                    group.addTask {
                        try await self.service.fetchPerson(from: person)
                    }
                }
                
                for try await person in group {
                    people.append(person)
                }
            }
        } catch {
            
        }
    }
}

#Playground {
    let vm = FilmDetailViewModel()
    let film = MockGhibliService().fetchFilm()
    await vm.fetch(for: film)
    for person in vm.people {
        print(person)
    }
}
