//
//  MovieServiceProtocol.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 05/06/25.
//

protocol MOVIE_SERVICE {
    func fetchMovies(from endpoint: MovieListEndpoint) async throws -> [any MOVIE]
}
