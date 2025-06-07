//
//  MovieResponse.swift
//  ListMovies
//
//  Created by Fulvio Resendes on 30/05/25.
//


// MARK: - API Models
struct MovieResponse: Codable {
    let results: [APIMovie]
}

struct APIMovie: Codable {
    let id: Int
    let title: String
    let overview: String
    let posterPath: String?
    let releaseDate: String?

    enum CodingKeys: String, CodingKey {
        case id, title, overview
        case posterPath = "poster_path"
        case releaseDate = "release_date"
    }
}
