//
//  GhibliMoviesTests.swift
//  GhibliMoviesTests
//
//  Created by giovanna pezzini on 2025/10/31.
//

import Foundation
import Testing
@testable import GhibliMovies

struct GhibliMoviesTests {
    
    @MainActor
    @Test func testInitialState() async throws {
        let service = MockGhibliService(mockFilms: mockFilms)
        let viewModel = SearchFilmsViewModel(service: service)
        
        #expect(viewModel.state.data == nil)
        
        if case .idle = viewModel.state {
            
        } else {
            Issue.record("Expected idle state")
        }
    }
    
    @MainActor
    @Test("Search with query filters results")
    func testSearchWithQuery() async throws {
        let service = MockGhibliService(mockFilms: mockFilms)
        let viewModel = SearchFilmsViewModel(service: service)
        
        await viewModel.fetch(for: "Totoro")
        
        #expect(viewModel.state.data?.first?.title == "My Neighbor Totoro")
    }

    @MainActor
    @Test("Search result gives error")
    func testSearchWithError() async throws {
        let service = MockGhibliService(mockFilms: mockFilms,
                                        shouldThrowError: true)
        let viewModel = SearchFilmsViewModel(service: service)
        
        await viewModel.fetch(for: "Totoro")
        
        #expect(viewModel.state.error != nil)
    }

    // MARK: - Mock
    struct MockGhibliService: GhibliService {
        let mockFilms: [Film]
        let shouldThrowError: Bool
        
        init(mockFilms: [Film], shouldThrowError: Bool = false) {
            self.mockFilms = mockFilms
            self.shouldThrowError = shouldThrowError
        }

        func fetchFilms() async throws -> [Film] {
            if shouldThrowError {
                throw APIError.networkError(NSError(domain: "Test", code: -1))
            }
            
            return mockFilms
        }
        
        func fetchPerson(from urlString: String) async throws -> Person {
            return Person(id: "", name: "", gender: "", age: "", eyeColor: "", hairColor: "", films: [], species: "", url: "")
        }
        
        func searchFilm(_ searchTerm: String) async throws -> [Film] {
            if shouldThrowError {
                throw APIError.networkError(NSError(domain: "Test", code: -1))
            }
            
            if searchTerm.isEmpty {
                return mockFilms
            }
            
            return mockFilms.filter {
                $0.title.localizedCaseInsensitiveContains(searchTerm)
            }
        }
    }
    
    // MARK: - Test data
    let mockFilms = [
        Film(id: "1",
             title: "My Neighbor Totoro",
             description: "Two sisters discover Totoro",
             director: "Hayao Miyazaki",
             producer: "Hayao Miyazaki",
             releaseYear: "1988",
             duration: "",
             score: "",
             image: "",
             bannerImage: "",
             people: []),
        Film(id: "2",
             title: "Spirited Away",
             description: "A girl enters a spirit world",
             director: "Hayao Miyazaki",
             producer: "Toshio Suzuki",
             releaseYear: "2001",
             duration: "",
             score: "",
             image: "",
             bannerImage: "",
             people: []),
        Film(id: "3",
             title: "Princess Mononoke",
             description: "A prince fights to save the forest",
             director: "Hayao Miyazaki",
             producer: "Toshio Suzuki",
             releaseYear: "1997",
             duration: "",
             score: "",
             image: "",
             bannerImage: "",
             people: [])
    ]
}
