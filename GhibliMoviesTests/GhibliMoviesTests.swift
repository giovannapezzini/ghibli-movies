//
//  GhibliMoviesTests.swift
//  GhibliMoviesTests
//
//  Created by giovanna pezzini on 2025/10/31.
//

import Foundation
import Testing
@testable import GhibliMovies

@MainActor
struct GhibliMoviesTests {
    
    @Test func testInitialState() async {
        let service = MockGhibliService(mockFilms: mockFilms)
        let viewModel = SearchFilmsViewModel(service: service)
        
        #expect(viewModel.state.data == nil)
        #expect(viewModel.state == .idle)
    }
    
    @Test("Search with query filters results")
    func testSearchWithQuery() async {
        let service = MockGhibliService(mockFilms: mockFilms)
        let viewModel = SearchFilmsViewModel(service: service)
        
        await viewModel.fetch(for: "Totoro")
        
        #expect(viewModel.state.data?.first?.title == "My Neighbor Totoro")
    }

    @Test("Search result gives error")
    func testSearchWithError() async {
        let service = MockGhibliService(mockFilms: mockFilms,
                                        shouldThrowError: true)
        let viewModel = SearchFilmsViewModel(service: service)
        
        await viewModel.fetch(for: "Totoro")
        
        #expect(viewModel.state.error != nil)
    }

    @Test("Task cancellation after API call prevents state update")
    func testCancellationAfterAPICall() async {
        let service = MockGhibliService(mockFilms: mockFilms,
                                        fetchDelay: .milliseconds(100))
        let viewModel = SearchFilmsViewModel(service: service)
        
        let task = Task {
            await viewModel.fetch(for: "Totoro")
        }
        try? await Task.sleep(for: .milliseconds(550))
        task.cancel()
        
        await task.value
        
        #expect(service.searchFilmCallCount == 1)
        #expect(service.lastSearchTerm == "Totoro")
        #expect(viewModel.state.error != nil)
    }

    @Test("Task is not fetching data too frequently")
    func testDebounceTiming() async {
        let service = MockGhibliService(mockFilms: mockFilms,
                                        fetchDelay: .milliseconds(100))
        let viewModel = SearchFilmsViewModel(service: service)
        
        let task = Task {
            await viewModel.fetch(for: "Totoro")
        }
        
        // Cancel before debounce timing of 500ms is over
        try? await Task.sleep(for: .milliseconds(450))
        task.cancel()
        
        await task.value
        
        #expect(service.searchFilmCallCount == 0)
        #expect(service.lastSearchTerm == "")
        #expect(viewModel.state == .idle)
    }

    // MARK: - Mock
    class MockGhibliService: GhibliService, @unchecked Sendable {
        let mockFilms: [Film]
        let fetchDelay: Duration
        let shouldThrowError: Bool
        
        init(mockFilms: [Film],
             fetchDelay: Duration = .zero,
             shouldThrowError: Bool = false) {
            self.mockFilms = mockFilms
            self.fetchDelay = fetchDelay
            self.shouldThrowError = shouldThrowError
        }

        func fetchFilms() async throws -> [Film] {
            
            if shouldThrowError {
                throw APIError.networkError(NSError(domain: "Test", code: -1))
            }
            
            if fetchDelay > .zero {
                try? await Task.sleep(for: fetchDelay)
            }

            return mockFilms
        }
        
        func fetchPerson(from urlString: String) async throws -> Person {
            return Person(id: "", name: "", gender: "", age: "", eyeColor: "", hairColor: "", films: [], species: "", url: "")
        }
        
        private(set) var searchFilmCallCount = 0
        private(set) var lastSearchTerm: String = ""
        func searchFilm(_ searchTerm: String) async throws -> [Film] {
            searchFilmCallCount += 1
            lastSearchTerm = searchTerm
            
            if shouldThrowError {
                throw APIError.networkError(NSError(domain: "Test", code: -1))
            }
            
            if fetchDelay > .zero {
                try? await Task.sleep(for: fetchDelay)
            }
            
            try Task.checkCancellation()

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
