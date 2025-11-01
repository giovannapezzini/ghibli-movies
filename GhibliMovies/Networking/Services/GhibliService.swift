//
//  GhibliService.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/10/31.
//

import Foundation

protocol GhibliService {
    func fetchFilms() async throws -> [Film]
}
