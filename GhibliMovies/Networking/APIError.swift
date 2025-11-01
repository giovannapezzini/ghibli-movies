//
//  APIError.swift
//  GhibliMovies
//
//  Created by giovanna pezzini on 2025/11/01.
//

import Foundation

enum APIError: LocalizedError {
    case decoding(Error)
    case invalidResponse
    case invalidURL
    case networkError(Error)

    var errorDescription: String? {
        switch self {
        case .decoding(let error):
            return "Failed to decode response: \(error.localizedDescription)"
        case .invalidResponse:
            return "Invalid response from server"
        case .invalidURL:
            return "The URL is invalid"
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        }
    }
}
