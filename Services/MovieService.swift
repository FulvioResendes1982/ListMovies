//
//  MovieService.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 05/06/25.
//

import Foundation

@MainActor
class MovieService: MOVIE_SERVICE {
    let apiKey = ProcessInfo.processInfo.environment["API_KEY"] ?? "KEY"
    var movieResponse: MovieResponse = MovieResponse(results: [])
    
    func fetchMovies(from endpoint: MovieListEndpoint) async throws -> [any MOVIE] {
        let urlString = "https://api.themoviedb.org/3/movie/\(endpoint)?api_key=\(apiKey)&language=en-US"
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        guard case let (data?, response) = try await URLSession.shared.data(from: url) else {
            throw MovieError.noData
        }
        
        guard let httpResponse = response as? HTTPURLResponse, 200..<300 ~= httpResponse.statusCode else {
            throw MovieError.invalidResponse
        }
        
        do {
            movieResponse = try JSONDecoder().decode(MovieResponse.self, from: data)
        } catch {
            throw MovieError.serializationError
        }
        
        return try movieResponse.results.map { apiMovie in
            switch endpoint {
                case .popular:
                    Movie(
                        id: apiMovie.id,
                        title: apiMovie.title,
                        overview: apiMovie.overview,
                        posterPath: apiMovie.posterPath,
                        releaseDate: apiMovie.releaseDate?.toSimpleDate()
                    )
                case .upcoming:
                    UpcomingMovie(
                        id: apiMovie.id,
                        title: apiMovie.title,
                        overview: apiMovie.overview,
                        posterPath: apiMovie.posterPath,
                        releaseDate: apiMovie.releaseDate?.toSimpleDate()
                    )
                default:
                    throw MovieError.invalidResponse
            }
        }
    }
}
